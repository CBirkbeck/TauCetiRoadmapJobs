# Review of HermiteExpansionsInPolarCoordinates (pull request #9844 at a7e7ada)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every identity, constant and Check of the fifteen sections was recomputed (by hand, or numerically for §§3.2 and 3.3) and agrees with the README and with `Suggested.lean`, which elaborates with 22 `sorry` warnings and nothing else; the six supplier citations resolve on main and state what is used. There are three small corrections and one format note, none blocking. No cited book could be read legally, so no locator was checked against its text; that, and the README's link to the author's own formalization, are left to the human reviewers.

## C01 — Six sections carry no source locator, and the README does not say that their statements are derived here

A reader of §§1.4, 2.2, 2.3, 4.1, 4.2 and 4.3 finds a route but no locator, and cannot tell whether a source was forgotten or the statement is this roadmap's own derivation. The same holds for the equivalence of §3.1 (only the differential equation and the polar Laplacian are cited, lines 278–279) and for the Hille–Hardy formula at parameters `a ≤ −1` (the citation at lines 354–355 is "for `a > −1`"). The routes are complete: I followed each one and recomputed its Checks, so no result is unsupported.

The smallest change is one sentence in each of these sections saying that the statement is proved here from the sections its `*Needs:*` line names, or a locator where a source states it (for §2.2 the polar basis presumably has one in the chapter already cited for §2.1).

## C02 — Three `*Needs:*` lines cover targets with different needs

The line of §3.3 (lines 384–385) lists §2.2, SpecialFunctionsBessel §1.3 and OrnsteinUhlenbeckSemigroup §1.2, but the generating function and the Hille–Hardy formula use none of them: their routes use only LaguerreJacobi §§1.1 and 1.3. Only the Bessel form uses SpecialFunctionsBessel, and only Mehler's kernel uses §2.2 and OrnsteinUhlenbeckSemigroup. An implementer of the Hille–Hardy formula is therefore scheduled behind Layer 2 and two suppliers it does not touch. In the same way §2.2 on the line of §4.1 serves only the third target, and SpecialFunctionsHigherSpheres §3.3 on the line of §5.2 serves only the last bullet.

Either say on each line which target needs which item, or give Mehler's kernel in polar coordinates a section of its own at the end of Layer 3.

## C03 — Three declarations of `Suggested.lean` are proved support lemmas, not headline statements

`laplacian_pow_eq_zero`, `heatMap_eq_sum` and `jetPairing_normSq_mul` (lines 67, 78 and 130) are proved in the file. They ask an implementer for nothing, and a reader counting the acceptance statements sees 25 theorems where 22 are open. `heatMap_eq_sum` does test the definition of `heatMap`, since it shows the cut-off in the definition is immaterial. If they are kept, the module docstring could call them sanity checks of the definitions rather than statements of the roadmap.

## N01 — Two phrases describe the process and not the mathematics

The module docstring says the three proofs are "to be moved as they stand" (line 37 of `Suggested.lean`). The fourth Check of §1.3 (README line 154) says the conversion was "verified in exact arithmetic" without giving a value a reader can recompute; one instance would do, for example `d = 3`, `n = 1`, `h = X₁`: `𝓗(r²X₁) = (r² − 5)X₁`.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | LaguerreJacobi §2.3 | yes, on main | yes | orthogonality with norm `Γ(n+α+1)/n!` for `α > −1`; here `a = l + d/2 − 1 ≥ −1/2` |
| 3.3 | LaguerreJacobi §1.1 | yes, on main | yes | the explicit sum; same polynomial as Tau Ceti's `Polynomial.laguerre` |
| 3.3 | LaguerreJacobi §1.3 | yes, on main | yes | Rodrigues on `x > 0` for real `α`; the route uses it for `a > −1`, `x > 0` only |
| 3.3 | SpecialFunctionsBessel §1.3 | yes, on main | yes | `I_ν` for real `ν`, `x > 0`; the Bessel form is stated for `xyr > 0` |
| 3.3 | OrnsteinUhlenbeckSemigroup §1.2 | yes, on main | yes | Mehler's series, absolutely convergent for `0 < ρ < 1`; the route uses it at `|ρ|` and at `x = y` only |
| 5.2 | SpecialFunctionsHigherSpheres §3.3 | yes, on main | yes | zonal harmonic for `n ≥ 2`; the bullet is stated for `d ≥ 2` |

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 monomials, orthonormal rows | `X²`, `X³`, `X₁²X₂`; `A = (3/5, 4/5)`; `A = (1, 1)` | `X²−1`, `X³−3X`, `(X₁²−1)X₂`; `Δ(p∘A) = Σ(AAᵀ)∂∂p`; `(X+Y)²−2` against `(X+Y)²−1` | holds; control fails as claimed | none |
| 1.1 one variable | `hermiteHeat` recursion `X·H − t·H′` at the pin | equals `exp(−tΔ/2)Xⁿ` | holds | none |
| 1.2 Gaussian average, isometry | `t = 1/2`, `p = X²`; `p = q = X₁X₂`, `X₁²`; `X⁴·X²` | `x²+1`; `1`, `2` both sides; `E x⁶ = 15` | holds | none |
| 1.2 adjoint of Laplacian | `p = 1`, `q = X₁²` | `jetPairing(r², X₁²) = 2 = Δ X₁²` | holds (proved in file) | none |
| 1.3 conversion (headline) | general `n, l, d`; `d = 0`; `d = 3`, `n = 1`, `h = X₁` | `Δʲ(r²ⁿh) = 4ʲ n!/(n−j)! (n+a−j+1)_j r^{2(n−j)}h`; coefficient `(−2)ʲC(n,j)(n+a−j+1)_j` both sides; `d = 0`: `L_n^{(−1)}(0) = 0`; `(r²−5)X₁` | holds, also for empty `σ` | none |
| 1.4 Laguerre as sum of products | `d = 2, n = 1`; `d = 3, n = 2`; `d = 0`; `L^{(0)}` at `d = 3` | `r²−2 = He₂+He₂`; coefficients `2` and `1`; `0 =` empty sum; constant `−3` against `−2` | holds | none |
| 2.1 inner products (headline) | general; `d = 3, n = 1, h = X₁`; `d = 1, h = 1` | polar integral `(2π)^{−d/2}·2^a Γ(n+a+1)/n!·2π^{d/2}/Γ(d/2) = 2^l(d/2)_{n+l}/n!`; `(25−50+35)/4 = 5/2`; `4ⁿn!(1/2)_n = (2n)!` | holds | none |
| 2.1 norm for weight `e^{−|x|²}` | `n = 2, j = 1` | `(d/2)_{n−j}/j! = d/2 = Var` of a Gamma(`d/2`) variable | README's value holds; the printed value was not read | none |
| 2.2 polar Hilbert basis (headline) | `d = 3`, `k ≤ 5`; `d = 1`; `d = 2, k = 2` | dimensions `1,3,6,10,15,21` = sums of `2l+1`; `κ l` empty for `l ≥ 2`; span `r²−2, x₁²−x₂², x₁x₂` | holds; Lean normalization equals README's | none |
| 2.3 Lebesgue basis (headline) | `n = l = 0`; `d = 1, n = 0, l = 1`; `π|x|²` argument | density `2^{d/2}e^{−2π|x|²}`; `N² = 4π√2`, integral `1/(4π√2)`; control integral `2^{−d/2}d/4 ≠ 0` | holds | none |
| 3.1 joint eigenspaces (headline) | `d = 1` (all `l`), `d = 2`, `d = 3`, `p = X₁(r²−5)`; `r²−3` at `d = 2` | `Λ = 0` on all of `ℝ[X]` at `d = 1`, so `l ≥ 2` forces `p = 0` on both sides; `l²` strictly increasing; `Np = 3p`, `Λp = −2p`; `N(r²−3) = 2r²−4` | iff holds in both directions | none |
| 3.2 moments and Fourier eigenvalue (headline) | `d = 1, n = l = 1, ξ = 0.4`; `d = 3, n = 1, l = 0, |ξ| = 0.7`; `k = 1`; `d = 0` | `0.1196997419`; `−0.3386662518` (transform is its negative); `−iξe^{−ξ²/2}`; `d = 0`: `L_n^{(−1)}(0)=0` | holds, sign `(−i)^{2n+l}` for kernel `e^{−2πi⟨x,ξ⟩}` | none |
| 3.3 generating function | `a = −2.5, x = 1.2, r = 0.4`; first order in `r` | `0.2088292314` both sides; `a+1−x` | holds | none |
| 3.3 Hille–Hardy (headline) | `(a, r)` = `(0.5, 0.4)`, `(0.5, −0.4)`, `(−1, 0.4)`, `(−2, 0.4)`, `(−2.5, 0.4)` at `x = 1.2, y = 0.7`; control | `1.1966671622`, `1.0428039000`, `0.4063579201`, `0.0993902425`, `0.0764949978`, both sides each; control `0.9696808737` | holds, poles of `Γ` included | none |
| 3.3 Mehler in polar form | `d = 2, ρ = −0.6`, the README's points | Cartesian series, closed kernel and polar series all `0.8024858774` | holds | none |
| 4.1 rotation, orthogonality (headline) | `c = 3/5, s = 4/5, m = 2, n = 1`; `c = s = 1/√2, m = n = 1` | `b = 48/125, 8/125, −69/125, −36/125`; `Σ j!(3−j)! b_j² = 31250/15625 = 2`; `(y²−x²)/2` | holds | none |
| 4.2 function of the difference (headline) | `p = q = X₁, F = z₁²`; `d = 2, p = q = X₁X₂, F = |z|⁴`; `p = X₁², q = X₁X₂, F = z₁³z₂`; `F = 1` | `−1` both sides; `8/4 = 2`; `6/4 = 3/2`; `0` | holds, sign `(−1)^k` | none |
| 4.3 barycentre (headline) | `S₁ = [[2,1],[1,2]], S₂ = diag(1,3)`; `diag(1,0), diag(2,0)`; `S₂ = 0`; `v = (2, 1)` | `K = [[9,1],[3,5]]/14`, covariance `[[9,3],[3,15]]/14`; `diag(1/3,0)`, `diag(2/3,0)`; projection; cross-covariance `½I` | holds, singular sums included | none |
| 5.1 Rodrigues (headline) | `k = 1, 2, 3`; `∂₁²∂₂` at `d = 2`; permanents | `−⟨w,x⟩e`, `(⟨w₁,x⟩⟨w₂,x⟩−⟨w₁,w₂⟩)e`; `−(x₁²−1)x₂e`; `2` and `1` | holds | none |
| 5.2 harmonic projection (headline) | `k = 2`; `d = 3, k = 4`; `d = 1, k = 2`; denominators | `XᵢXⱼ−δᵢⱼr²/d`; `−6/7`, `24/280 = 3/35`; `X²−X² = 0`; factors `≥ k+d−2 ≥ 1` | holds; nonvanishing for `d ≥ 1` | none |
| worked example | thirteen functions, `d = 3` | squares `1, 1, 6, 1, 4/3, 10`; `⟨x₁(r²−3), x₁⟩ = 2` | holds | none |
| C02: needs of §3.3 | route of Hille–Hardy read item by item | uses explicit sum and Rodrigues only | line over-lists | small correction |
| C03: proved declarations | each sorried theorem tried with `rfl`, `simp`, `simp` with the definitions unfolded, `infer_instance` | none of the 22 closes; 3 theorems are proved in the file | no padding among targets | small correction |

- Source locators checked against the text: 0 of 17 (no cited book is legally readable; see below).
- Library declarations opened at the pins: 15 of Tau Ceti (among them `MvPolynomial.existsUnique_sum_normSq_pow_mul_eq` and `MvPolynomial.laplacian_linearSubst_of_mul_transpose_eq_one`, square matrices only, as the README says; `TauCeti.hermiteHeat`; `Polynomial.laguerre`; `Matrix.covariancePseudoInverse`; `ProbabilityTheory.HasLaw.indepFun_gaussianResidual`; `Polynomial.hasSum_laguerre_generating`, the other generating function) and 10 of Mathlib; all exist in the files the README names.
- Cross-roadmap citations resolved on main: 6 on `*Needs:*` lines (table above) and 14 in the scope section; all ids exist with the stated subject.
- Dependency check: `depcheck: 168 roadmaps, 1147 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Signs check: 0 problems.
- Elaboration of `Suggested.lean`: 22 `sorry` warnings, no error, no other warning. The 32 elaborated types were compared with the README; the only binder absent from a type is `[Algebra ℚ R]` on two proved lemmas, omitted on purpose.
- Duplication by object: no heat operator on `MvPolynomial`, polar basis, Hille–Hardy formula or explicit harmonic projection in the pinned Tau Ceti or Mathlib, on main, or at the open heads searched.
- Downstream use: polar Hilbert basis of §2.2, 5 clauses: Gaussian measure → Mathlib `stdGaussian`; `H_l` and its basis → Tau Ceti `harmonicSubmodule`; sphere mean → Mathlib `toSphere`; Laguerre factor → Tau Ceti `Polynomial.laguerre`; basis → Mathlib `HilbertBasis`. The statement is in `Suggested.lean` and elaborates with `[Nonempty σ]`, which is the README's `d ≥ 1`.
- Downstream use: collision-kernel reduction of §4.2, 4 clauses: `𝓗` → §1.1 `hermiteMap`; homogeneity → Mathlib `IsHomogeneous`; integrability of `F(z)(1+|z|)^{j+k}` → stated hypothesis; product measure → Mathlib. Stated in `Suggested.lean`.
- Filed text: none found.

Overlap check: read OrnsteinUhlenbeckSemigroup, QuantumHarmonicOscillator, SpecialFunctionsHigherSpheres (main), BesselFunctionsOfMatrixArgumentAndHankelTransforms, CollisionInvariantsAndHTheorem, SegalBargmannSpaceAndCoherentStates (open); nothing shared. The matrix-argument generating function of BesselFunctionsOfMatrixArgumentAndHankelTransforms §5.4 reduces at `m = 1` to the scalar one of §3.3 for `a > −1`, `x > 0` only; each keeps its own statement.

Source independence: 0 passages compared with 0 sources, since none of the four cited books is legally readable; largest share Dunkl–Xu, 12 of 17 locators; contents not read, and by the locators alone the layers do not follow a run of its chapters (Layer 1 ↔ §7.2, Layer 2 ↔ §§5.1 and 7.2, Layer 3 ↔ §§4.1, 5.1, 7.7, Layer 5 ↔ §7.1).

Research link: The polar basis, the isometry and the Fourier eigenfunctions are the trivial-group case of the Dunkl theory in Dunkl–Xu (2014), Chapter 7; the Hermite tensors and the thirteen moments are Grad's method in kinetic theory (Zhdanov 2002; Chapman–Cowling 1970). Rests on the README's own sources and motivation.

Scope: mainstream mathematics — headline targets are carried by Dunkl–Xu, *Orthogonal Polynomials of Several Variables*, 2nd ed., Cambridge University Press 2014, and Andrews–Askey–Roy, *Special Functions*, Cambridge University Press 1999; Zhdanov, CRC Press 2002. Publishers and years verified from the Crossref records of their DOIs. The author's own repository is cited as a prior formalization only.

## Filed text

Filed text: none found.

## Not verifiable

- Dunkl–Xu, second edition: every locator (Lemma 7.2.6, Theorems 7.1.15, 7.2.7 and 7.7.5, Propositions 4.1.6 and 7.7.2, (2.6.14), (5.1.6), (5.1.7)); the publisher's page is the only copy found and is not a legal source for the text.
- The README's statement that the constant printed after Dunkl–Xu (5.1.6), p. 140, is wrong: the README's own value `(d/2)_{n−j}/j!` was recomputed and holds, but the printed value could not be read.
- Andrews–Askey–Roy (6.2.4), (6.2.25) and pp. 288–289; Zhdanov (4.1.1)–(4.1.3); Chapman–Cowling §7.5: no legal copy found.
- The description's statements about Tau Ceti after the pin and about open Mathlib pull requests: outside the pins this review reads.

## Source issues

- none

## For the human reviewers

- Not tested: Dunkl–Xu carries 12 of the README's 17 source locators and could not be read, so neither the wording nor the arrangement was compared with it, nor with the other three books.
- Licence: the README's section "Prior formalization" links the pull request author's own repository (Apache 2.0, by the README's account). `Suggested.lean` was not compared with that repository.
- The scalar Laguerre generating function and the Hille–Hardy formula (§3.3) are owned here and not added to LaguerreJacobi, whose scope neither claims nor excludes them; whether they belong there is a maintainer's choice.
