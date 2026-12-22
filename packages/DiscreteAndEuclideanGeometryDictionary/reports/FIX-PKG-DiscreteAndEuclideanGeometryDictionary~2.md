# FIX-PKG-DiscreteAndEuclideanGeometryDictionary~2: repair report

The review REV-PKG-DiscreteAndEuclideanGeometryDictionary raises one finding, F01 (P2). It lists no
small corrections and no format notes. Its adversarial table calls the same item R01; this report
uses the id from the list of findings, F01. The section `## For the human reviewers` (McM26 is
uncertified) lists no finding, so nothing was changed for it.

## F01 (P2) — applied

Old → new (README 7.2, last Check): "keeping the diagonal term k = 0 makes the integral diverge" →
the exp(−t) dt mixture represents p(r) = 1/(r + 1); keeping k = 0 adds `∫_0^∞ e^{−t} dt = 1 = p(0)`
(the *Diagonal* bullet) and gives π/sinh π ≈ 0.272; for the Lebesgue measure representing 1/r,
k = 0 adds `∫_0^∞ 1 ds` and the integral diverges.

Verification. The finding is right. The measure ν(dt) = e^{−t} dt is finite, of mass 1. It represents
`p(r) = ∫_0^∞ e^{−tr} e^{−t} dt = 1/(r + 1)`, so p(0) = 1 = ν([0, ∞)). The k = 0 term of θ₄ is 1, so the
diagonal contributes `∫_0^∞ 1 · e^{−t} dt = 1`, not ∞. The full sum
`Σ_{k∈ℤ} (−1)^k/(k² + 1) = π/(sinh π)` (the expansion `Σ_{k∈ℤ} (−1)^k/(k² + a²) = π/(a sinh πa)` at a = 1) is
absolutely convergent, since `Σ_{k∈ℤ} 1/(k² + 1) = π coth π ≈ 3.1533`. Numerically:

- the partial sum `Σ_{0<|k|≤2·10⁵} (−1)^k/(k² + 1)` is −0.727970945, and π/sinh π − 1 is
  −0.727970945;
- with the k = 0 term the sum is 0.272029055 = π/sinh π;
- a midpoint-rule integral of `θ₄(0 | it/π) e^{−t}` over (0, 60), with Jacobi's transformation
  used for t < 1/2, gives 0.272029055.

So the earlier clause was false. The repaired Check now tells apart the two kinds of representing
measure, finite (p(0) = ν's mass, finite) and infinite (p(0) = ∞). That is the distinction the
reviewer asked it to test. I worded the repair in my own words, with the sentence structure of the
review's suggested text, and tied it to the section's *Diagonal* bullet, which it now agrees with:
`C_p + p(0) = (π/sinh π − 1) + 1`.

Pattern. I searched README.md and Suggested.lean for other convergence or diagonal claims about the
same example (`diverg`, `diagonal`, `sinh`, `1/r`, `Lebesgue`, `θ₄`, `p(0)`). The other hits are
all correct:

- README 7.2 *Diagonal* bullet: the energy of BFS26 (A.3) is C + p(0) when p(0) is finite.
- README 7.2 *Laplace mixtures* bullet: Σ_x |ε(x)| diverges for a periodic ε ≠ 0 when d ≥ 1.
- References entry for SpecialFunctionsTheta §1.1.
- The docstring of `ionicEnergy_eq_integral`, which says nothing about the diagonal.

No Lean statement changed. Neither headline (`ionicEnergy_mul_period`, `ionicEnergy_eq_integral`)
involves the diagonal, as the review says.

## Checks

- **Elaboration** (`lake env lean` on `packages/DiscreteAndEuclideanGeometryDictionary/Suggested.lean`,
  run from the content checkout): exit 0. The only diagnostics are the `declaration uses 'sorry'`
  warnings of the 11 admitted theorems. The file reports line 275 twice, at `ionicEnergy_mul_period`.
  There are no errors and no other warnings. Suggested.lean is unchanged in this round, so its
  `#check @name` signatures are unchanged as well. The review elaborated all 32 of them with
  `#check @name`, and no section binder was lost.
- **Dependency check** (`gate --depcheck … --movable`):

  ```text
  depcheck: 70 roadmaps, 255 edges, 0 problem(s)
  ```

  There is no UPWARD, CYCLE or `moved:` line.
- **Section check** (`gate --sections`):

  ```text
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GradedPosetsAndGeometricLattices (#6060 at 2b09c67)
  sections: 0 finding(s) against 4096790ffc40 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

No gate failures were listed for this round.

## Adversarial pass on the changed statement

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| ν(dt) = e^{−t} dt represents 1/(r + 1) | r = 0, 1 | ∫ e^{−t} dt = 1 = 1/(0+1); ∫ e^{−2t} dt = 1/2 = 1/(1+1) | holds | stated in the Check |
| `Σ_{k≠0} (−1)^k/(k² + 1) = π/sinh π − 1` | partial sum, abs(k) ≤ 2·10⁵ | −0.727970945 vs −0.727970945 | holds | none (value kept) |
| keeping k = 0 in the e^{−t} mixture adds p(0) = 1 | ν = e^{−t} dt | ∫ e^{−t} dt = 1; −0.727970945 + 1 = 0.272029055 = π/sinh π; quadrature of the integral of θ₄(0, τ = it/π) e^{−t} over (0, 60) = 0.272029055 | finite, the old clause false | clause replaced |
| absolute convergence with the diagonal | Σ_{k∈ℤ} 1/(k² + 1) | π coth π ≈ 3.1533 < ∞ | holds | none |
| keeping k = 0 in the Lebesgue mixture diverges | ν = Lebesgue on [0, ∞), p(r) = 1/r | ∫_0^∞ 1 ds = ∞; θ₄(0, τ = is/π) → 1 as s → ∞ so ∫ θ₄ ds = ∞; p(0) = 1/0 undefined | holds | clause now attached to this measure |
| agreement with the *Diagonal* bullet | p(r) = 1/(r + 1), ε = (−1)^x, N = 2 | C_p + p(0) = (π/sinh π − 1) + 1 = π/sinh π = the BFS26 (A.3) energy N^{−1} Σ_{y∈K_2} Σ_x ε(x)ε(y)p((x−y)²) | agrees | none |
| agreement with *Laplace mixtures* (ν({0}) = 0 forced) | both measures | e^{−t} dt and Lebesgue have no atom at 0 | agrees | none |
| Lebesgue part of the Check (unchanged) | p(r) = 1/r | Σ_{k≠0} (−1)^k/k² = −1.644934067 = −π²/6; absolute sum π²/3 | holds | none |

## Supplier citations of the changed sections

The only changed section is 7.2. Its Check uses θ₄ from SpecialFunctionsTheta §1.1, unchanged.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.2 | SpecialFunctionsTheta §1.1 | yes, on main (`### 1.1 Definitions and Fourier series`) | yes | θ₄(z, τ) = Σ_{n∈ℤ} (−1)ⁿ q^{n²} e^{2inz}, q = e^{iπτ}; so θ₄ at z = 0, τ = it/π is Σ (−1)ⁿ e^{−tn²} |

## For the maintainer

- No Lean name changed, and no other roadmap is affected. Nothing changed in metadata.toml,
  sources.toml, the plan's gaps, additions.json or additions/.
- The overlap listing shows no other open pull request that changes this roadmap.
- Ownership against open pull requests was not re-examined: this round adds no construction.

## Filed text

| Filed section | Where | Mark | Note |
|---|---|---|---|
| Ionic crystal energy | 7.2 | same | Neither the filed statement nor filed Checks 1–4 changed. The clause corrected under F01 belongs to a Check added in the package (the 1/r and e^{−t} mixture example), not to the filed text. |

No other filed section was touched.

## Beyond the filed text

- In the last Check of 7.2: the e^{−t} dt mixture represents 1/(r + 1); its diagonal adds p(0) = 1,
  giving π/sinh π; for the Lebesgue mixture the diagonal diverges. This replaces the package's false
  clause and was already beyond the filed text.

## Doubts about the filed text

None.
