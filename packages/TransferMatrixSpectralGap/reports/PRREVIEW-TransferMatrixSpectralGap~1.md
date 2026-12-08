# Review of TransferMatrixSpectralGap (pull request #4681 at 81355f7)

**Verdict:** needs changes

**Summary.** Needs changes. The two stated inequalities are true as written (checked by hand on the spectral expansion and on small instances), but the roadmap rests on a Tau Ceti module that does not exist at the pin, the same two theorems are already owned by Layer 4 of the open roadmap TightBindingAlphaModelDimensionlessConstants, the statements are narrower than the mathematics (real entries, `Fin n`, non-negative subleading spectrum), and no statement has a source. Four findings, three small corrections, two format notes; whether a two-inequality roadmap with no cited literature is in scope is left to the human reviewers.

## R01 (P1) — The supplier `TauCeti.Analysis.Matrix.SpectralMeasure.Vector` and its two cited declarations do not exist in the pinned Tau Ceti

An implementer of 1.1 is sent to a vector spectral measure and its moment identity that nobody provides, and the scope section hands the "general spectral-measure construction" to that same missing module, so the prerequisite has no owner.

At the pinned Tau Ceti (rev `2fd255d`), `TauCeti/Analysis/Matrix/SpectralMeasure/` contains only `RankPerturbation.lean`; `TauCeti/Analysis/Matrix/SpectralMeasure.lean` defines the empirical measure of the eigenvalues, `Matrix.spectralMeasure A hA : ProbabilityMeasure ℝ`, which does not depend on a vector. The strings `vectorSpectralMeasure`, `integral_pow_vectorSpectralMeasure` and `integral_vectorSpectralMeasure` occur nowhere in the pinned Tau Ceti or Mathlib. The README cites them in the Summary (line 3), in the suppliers line of 1.1 (line 20) and in both scope bullets (lines 31–32).

Smallest change: make the missing step a target of this roadmap. A Layer 0 that states, for hermitian `T` and a vector `x`, the expansion `x ⬝ᵥ (T ^ k *ᵥ x) = ∑ j, μ_j ^ k * c_j²` and `x ⬝ᵥ x = ∑ j, c_j²` (or the measure `∑ j, c_j² δ_{μ_j}` with its `k`-th moment) suffices, with *Needs:* Mathlib `Matrix.IsHermitian.spectral_theorem`, `Matrix.IsHermitian.eigenvectorBasis`; then 1.1 needs that layer and the scope bullets say this roadmap owns it.

## R02 (P2) — Both theorems are already stated and owned by Layer 4 of TightBindingAlphaModelDimensionlessConstants

Two open roadmaps own the same object, so an implementer cannot tell which statement is the target and the library would receive the result twice.

TightBindingAlphaModelDimensionlessConstants (open pull request #3912, same author), `README.md` §4.1 and §4.2, states the two-sided bound and the exponential bound with the same carrier, the same hypotheses and the same right-hand sides; its `Suggested.lean` declares `connected_bounds` and `connected_le_exp` (lines 196 and 209), and its scope section says it owns "the transfer-matrix spectral-gap correlation-decay prerequisite". This README's line 5 and its first scope bullet claim the same ownership; the pull-request description does not mention the other roadmap.

Smallest change: one owner. Either this roadmap keeps the two theorems and the other roadmap's Layer 4 is replaced there by a citation of TransferMatrixSpectralGap §1.1–1.2, or this roadmap is withdrawn in favour of that Layer 4. Until then, say in the scope section which of the two it is.

## R03 (P2) — The statements are fixed to real matrices indexed by `Fin n` with non-negative subleading eigenvalues, which excludes standard transfer matrices and is narrower than the supplier

A roadmap states the general result; here the carrier and the sign hypothesis are those of one use, and the theorem does not apply to symmetric transfer matrices with a negative eigenvalue.

Mathlib's `Matrix.IsHermitian.eigenvalues` and `eigenvectorBasis` (`Mathlib/Analysis/Matrix/Spectrum.lean`) are declared for `{𝕜} [RCLike 𝕜] {n} [Fintype n] [DecidableEq n]`; the README and `Suggested.lean` take `Matrix (Fin n) (Fin n) ℝ`, while the title says hermitian. On the spectrum: the nearest-neighbour Ising chain with antiferromagnetic coupling has transfer matrix `!![e⁻ᴶ, eᴶ; eᴶ, e⁻ᴶ]` (`J > 0`), with eigenvalues `e⁻ᴶ + eᴶ` and `e⁻ᴶ − eᴶ < 0` (for `J = 1`: 3.086 and −2.350), so the hypothesis `0 ≤ μ_j` of 1.1 fails, although the connected part still decays: with `|μ_j| ≤ λ₁` for `j ≠ i₀` the expansion `∑_{j ≠ i₀} μ_j ^ k c_j²` gives `|connectedPart| ≤ λ₁ ^ k (‖x‖² − c_{i₀}²)`.

Smallest change: state 1.1 and 1.2 for `T : Matrix n n 𝕜` with `[RCLike 𝕜] [Fintype n] [DecidableEq n]` (the quadratic form being `RCLike.re (star x ⬝ᵥ (T ^ k *ᵥ x))`), with the hypothesis `|μ_j| ≤ λ₁` and the conclusion on the absolute value; keep the present lower bound `0 ≤ connectedPart` as the additional clause under `0 ≤ μ_j`.

## R04 (P2) — No statement has a source: the README has no reference and no locator

A reader cannot check that these are the statements the literature calls the spectral-gap bound and exponential decay of connected correlations, nor place the roadmap in it.

The README has no References section; 1.1 carries only a suppliers line, and the line labelled "*Source:*" in 1.2 (line 27) names two library lemmas, which is a proof route, not a source.

Smallest change: add a References section and, at 1.1 and 1.2, the theorem or section number of a refereed text that derives the decay of the connected two-point function from the gap of a symmetric transfer matrix; relabel line 27 as the proof route.

## C01 — `Real.exp_natCast_mul`, cited in 1.2, is not a Mathlib declaration

A reader who searches for it finds nothing. The pinned Mathlib has `Real.exp_nat_mul (x : ℝ) (n : ℕ) : exp (n * x) = exp x ^ n` in `Mathlib/Analysis/Complex/Exponential.lean`; `Real.log_div` and `Finset.add_sum_erase` exist as cited. Replace the name in line 27.

## C02 — The README does not say which statement the roadmap is for, and nothing ties `connectedPart` to a correlation

The title promises decay of connected two-point correlations, but the object is the quadratic form `x ⬝ᵥ (T ^ k *ᵥ x) − μ_{i₀} ^ k c_{i₀}²` for an arbitrary vector `x`; the step from it to `⟨A₀ A_k⟩ − ⟨A⟩²` (taking `x = A v₀` for the leading eigenvector `v₀`, so that `c_{i₀} = ⟨A⟩`) is nowhere stated, and the only consumer is named in the pull-request description, not in the README. One sentence in the Summary saying what `x` is in the intended use, and which downstream statement consumes 1.2, would let a reader test the interface.

## C03 — The bound of 1.2 drops the term that 1.1 provides

1.1 gives `connectedPart / μ_{i₀} ^ k ≤ exp(−Δ k) · (x ⬝ᵥ x − eigenCoeffSq hT x i₀)`; 1.2 states it with `x ⬝ᵥ x`. For `T = diag(2, 1)`, `x = (1, 1)`, `k = 3` the left side is 0.125, the sharper right side 0.125 (equality) and the stated one 0.25. The sharper form is the variance `⟨A²⟩ − ⟨A⟩²` in the intended use and costs nothing; the author may prefer to state it.

## N01 — Line 5 ("No other roadmap on `main` states …") describes the repository at one moment; the ownership sentence of the scope section already carries the claim.

## N02 — The definitions have no Check. Two that would tell the conventions apart: for `T = diag(2, 1)`, `x = (1, 1)`, `λ₁ = 1` the connected part is 1 for every `k` and the upper bound of 1.1 is an equality; for `T = diag(2, −1)`, `x = (0, 1)`, `k = 1` the connected part is −1, so the lower bound needs `0 ≤ μ_j`.

## Questions for the author

- Is the module `TauCeti.Analysis.Matrix.SpectralMeasure.Vector` part of an open Tau Ceti pull request (the description names TauCeti#54100 as consumer)? I checked only the pinned revision; if so, the roadmap still has to state that layer itself, as R01 says.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `connected_bounds` (sampled; headline) | `T = diag(2,1)`, `x = (1,1)`, `λ₁ = 1`, any `k` | `x·Tᵏx = 2ᵏ+1`; connected `= 1`; bounds `0 ≤ 1 ≤ 1ᵏ·(2−1) = 1` | true, sharp | none |
| 1.1, `k = 0` and `μ_j = 0` | `T = diag(2,0)`, `k = 0` | `T⁰ = I`, `0⁰ = 1`: connected `= x·x − c²` = right side | true | none |
| 1.1, `n = 1`, `λ₁ < 0` | `T = (a)`, `λ₁ = −1` | connected `= 0`; right side `(−1)ᵏ·0 = 0` | true (hypothesis vacuous) | none |
| 1.1 general | expansion `∑_{j≠i₀} μ_jᵏ c_j²`, `0 ≤ μ_j ≤ λ₁` | each term in `[0, λ₁ᵏ c_j²]`; `∑_{j≠i₀} c_j² = x·x − c_{i₀}²` | true | none |
| 1.1 negative control | `T = diag(2,−1)`, `x = (0,1)`, `k = 1` | connected `= −1 < 0` | hypothesis `0 ≤ μ_j` needed for the lower bound | N02 |
| 1.1 hypothesis range | Ising chain, `J = 1`, antiferromagnetic | eigenvalues 3.086, −2.350 | theorem does not apply | R03 |
| 1.2 `connected_le_exp` (sampled; headline) | `T = diag(2,1)`, `x = (1,1)`, `λ₁ = 1`, `k = 3` | left `1/8 = 0.125`; right `exp(−3 log 2)·2 = 0.25` | true, not sharp | C03 |
| 1.2 general | `μ > λ₁ > 0` | `exp(−k log(μ/λ₁)) = (λ₁/μ)ᵏ`; left `≤ (λ₁/μ)ᵏ(x·x − c²) ≤ (λ₁/μ)ᵏ x·x` | true | none |
| `eigenCoeffSq` | `T = diag(2,1)`, `x = (1,1)` | `c₁² = c₂² = 1`, sum `2 = x·x` | Parseval holds | none |
| `spectralGap` convention | `μ = 2`, `λ₁ = 1` | `log 2 = 0.693 > 0`; inverse convention gives `−0.693`, right side of 1.2 would grow | sign pinned by 1.2 | none |
| Suppliers of 1.1 | pinned Tau Ceti, Mathlib | module and two declarations absent; `Finset.add_sum_erase` present | fails | R01 |

- Source locators checked against a text: 0 (the README cites none; the two sampled targets have no locator, R04).
- Library declarations opened at the pin: 7 (`Matrix.IsHermitian.eigenvalues`, `eigenvectorBasis`, `spectral_theorem` in `Mathlib/Analysis/Matrix/Spectrum.lean`; `Real.exp_nat_mul`; `Real.log_div`; `Finset.add_sum_erase`; `Matrix.spectralMeasure` in `TauCeti/Analysis/Matrix/SpectralMeasure.lean`).
- Cross-roadmap citations resolved: 0 in the README; 1 overlap read (TightBindingAlphaModelDimensionlessConstants §4.1–4.2 and its `Suggested.lean`).
- Automatic checks: all passed on this head. Dependency check: `depcheck: 45 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/TransferMatrixSpectralGap/Suggested.lean`: two `sorry` warnings, nothing else. Elaborated types of the five declarations compared with the README: they agree; no binder lost; no `set_option`, no sorry'd data.
- Padding: decided by reading, not by a tactic probe: neither theorem follows from the definitions or one library lemma (both need the spectral expansion); the three definitions are needed to state them.
- No change outside the roadmap folder.
- Downstream use: the README names no statement it exists for (C02); the pull-request description names a Tau Ceti pull request, which was not read. Taking 1.2 as the statement, 5 clauses: hermitian `T` → Mathlib `Matrix.IsHermitian`; eigenvalues and eigen-coordinates → Mathlib `eigenvalues`, `eigenvectorBasis`; gap hypotheses → explicit binders; spectral expansion of `x·Tᵏx` → no provider (R01); identification of `x` with an observable → no provider (C02).

Overlap check: read TightBindingAlphaModelDimensionlessConstants (open), ConstructiveFieldTheoryPhi4 and GibbsSpecificationsGeneralSpinAndPseudolikelihood (main); 1.1 and 1.2 are shared with TightBindingAlphaModelDimensionlessConstants Layer 4, no single owner (R02); ConstructiveFieldTheoryPhi4 leaves the transfer-matrix spectral representation of the two-point function to its planned Part II and states nothing that overlaps.

Source independence: 0 passages compared with 0 sources, because the README cites none; no largest share; contents comparison not applicable.

Research link: none found. The README cites no publication and names no downstream theory; the statements are the finite-dimensional spectral-gap argument for transfer matrices of one-dimensional lattice systems, which the README does not attribute.

## Not verifiable

- The consumer named in the pull-request description (a Tau Ceti pull request): not among the texts given for this review.

## Source issues

- none

## For the human reviewers

- **Scope.** The README cites no source and has no References section; its content is two inequalities for a finite hermitian matrix that follow from the spectral theorem in a few lines. Its only named consumer is a Tau Ceti pull request, in the description.
- **Scope.** The same two theorems are Layer 4 of the open roadmap TightBindingAlphaModelDimensionlessConstants (pull request #3912, same author); which of the two should carry them is a decision.
