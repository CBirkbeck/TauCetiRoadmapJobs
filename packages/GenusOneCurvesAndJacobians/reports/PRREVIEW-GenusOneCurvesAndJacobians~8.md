# Review of GenusOneCurvesAndJacobians (pull request #3790 at a1ceb67)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 77 lines changed since `b9fbc8f`, and both findings of the previous review are repaired. The sign rule of §4.3 is now `ξ_{gΦ} = −ξ_Φ` for `det g = −1`, with a correct instance in each degree, and the critical-model statement of §7.2 now has the hypothesis `C_Φ(K^sh) = ∅` and the second alternative in degree 4, as its sources do. The six small corrections and three format notes are also applied, and no repair introduced a new problem. There are no new remarks; one question to the author is carried over, and nothing is left for a human to decide.

## Questions for the author

- Carried over, the change does not bear on it: §3.2 says the Hesse polynomials `𝔇`, `𝔠₄`, `𝔠₆` have coefficients in `ℤ[1/6][c₄, c₆]`. In [FiH], §8, p. 20, `𝔠₆` is defined with the factor `1/(deg 𝔇 · deg 𝔠₄)`, which for n = 5 is `1/240`. Is 5 really absent from the denominators in degree 5? I did not compute the degree-5 Hesse polynomials.

## Previous findings

- R01 — repaired: §4.3 now reads "if `g ∈ 𝒢_n(K)` has `det g = −1`, then `gΦ` has the same invariants and `ξ_{gΦ} = −ξ_Φ`", with instances for n = 2, 3, 4, 5 and a negative-control Check for `−(Q₁, Q₂)` in degree 4.
- R02 — repaired: §7.2 now takes "an integral minimal model with `C_Φ(K^sh) = ∅`", gives `O_K`-equivalence for n = 2, 3, the two alternatives for n = 4 ([CFS], Proposition 5.6, p. 34) and `O_{K^sh}`-equivalence for n = 5 ([Fi5m], Theorem 7.7, p. 19).
- C01 — repaired: the locator of §4.3 names [Fi5I] for n = 5 and [CF], Theorem 11 and §6, Remarks (1)–(2), for n = 2, and says that n = 4 and positive characteristic are proved by the README's own argument.
- C02 — repaired: §1.1 defines `G_n` as the commutator subgroup of `𝒢_n`, with [Fi], §4, p. 8.
- C03 — repaired: §7.4 cites GeometryOfNumbersAndQuadraticArithmetic §5.1 and IntegralLattices Layer 2, item 2G; §7.3 cites Mathlib `NumberField.classNumber_eq_one_iff` and [Fi5m], Introduction, p. 1; the docstring of `fisherC4_smul_fisherC6_smul` points at the body of §2.7.
- C04 — repaired: the module docstring names `H¹(K, E[n])` with `Ob_n` as the missing carrier and says that Mathlib has `BrauerGroup`.
- C05 — repaired: invariance of the minimal level under unramified extensions is stated for all n, with [CFS], Theorem 3.6, and [Fi5m], §2 and §7.
- C06 — repaired: the description lists `fisherC4`, `fisherC6` with their invariance and weights, the Jacobian theorem in arbitrary degree among the statements not statable, and the two suppliers of §7.4.
- N01, N02, N03 — repaired: "README Convention 10"; "The Weierstrass model `π_5`"; "`Ob_n(ξ) = 0`".

## Verified sound

| Statement | Instances | README side | Computed | Result |
|---|---|---|---|---|
| §4.3 sign rule (changed; headline 3) | `[−1,0,I₂]`; `[−1,I₃]`; `[diag(−1,1),I₄]`; `[I₅,−I₅]` | `det = −1`, same invariants, `ξ_{gΦ} = −ξ_Φ` | `μ det M = −1`, `y ← −y` gives `(−P,Q)`; `−1·1`; `det M det N = −1`; `(det A)² det B = (−1)⁵`; `(−1)⁴c₄`, `(−1)⁶c₆` | agrees |
| §4.3 rule against §1.5 and the bijection | n = 2, `(P,Q) ↦ (−P,Q)` | `γ_g^*ω_Φ = −ω_{gΦ}`; classes of `H¹(K,E[2])` are their own negatives | `(det g)ω` with `det = −1`; `[1, −P, I₂]` has det 1 and sends `(P,Q)` to `(P−2P, Q+P²−P²) = (−P,Q)`, so the two are properly equivalent | consistent |
| §4.3 new Check, n = 4 | `[−I₂,I₄]` | `det = 1`, `ξ_{−Φ} = ξ_Φ` | `det(−I₂)·det(I₄) = 1`; `2δ(P) = δ(2P) ≠ 0` iff `2P ∉ 4E(K)` | true, and separates the old rule |
| §7.2 critical models (changed; headline 4) | `ε(x²−εz²)²+pz⁴` over `ℚ_p`, `p ≥ 5` | hypothesis `C_Φ(K^sh) = ∅` | soluble at `(1 : 0 : √ε)` over `ℚ_p^nr`, level 0: now outside the hypothesis, so no contradiction with level ≥ 1 of critical models | agrees with [CFS] Prop 5.6, [Fi5m] Thm 7.7 |
| §7.2 doubling in degree 4 | formula | `(pf(xQ₁+zQ₂), rdet(xQ₁+zQ₂))` of §2.5 | [CFS] (4.5) defines the doubling as that pair, with `Δ(Q₁,Q₂) = Δ(P,Q)`; §2.5 defines `pf`, `rdet` | agrees |
| §7.2 unramified invariance (changed) | n ≤ 4; n = 5 | all n | [CFS] Thm 3.6 states n = 2, 3, 4; [Fi5m] §2 p. 3 and §7 p. 19 state n = 5 | agrees |
| §1.1 `G_n` (changed) | n = 3, `[8, ½I₃]` | commutator subgroup, `SL₃` | `det = 8·(1/8) = 1` but not a commutator: excluded by the new wording | agrees |
| `fisherC4_smul_fisherC6_smul` (docstring changed) | `λ = 3` on the Weierstrass cubic with `(A,B) = (2,5)` | `λ⁴c₄`, `λ⁶c₆` | `(−7776, −3149280) = (3⁴·(−96), 3⁶·(−4320))` | agrees |

The rows of the previous review, of `b9fbc8f`, stand for every statement the change does not touch.

- Source locators checked against the text: 12, in [CFS] (4: Theorem 3.6 p. 11, Definition 5.1 p. 31, Proposition 5.6 p. 34, (4.5)), [Fi5m] (5: Introduction p. 1, §2 p. 3, Definition 7.2 p. 17, §7 and Theorem 7.7 p. 19), [Fi5I] (2: Theorem 6.1 p. 16, the remark on `−Φ` p. 17, and characteristic 0 from §5 on), [CF] (2: Theorem 11 p. 7, §6 Remarks (1)–(2) p. 11); all on the stated pages. Fi5I lines 480, 657–670; CF lines 255, 477–485; CFS lines 413, 1089–1091, 1220, 1337–1340; Fi5m lines 28–29, 110, 654, 719–724.
- Library declarations opened at the pin: Mathlib `NumberField.classNumber` and `NumberField.classNumber_eq_one_iff` (`Mathlib/NumberTheory/NumberField/ClassNumber.lean`; the latter is `classNumber K = 1 ↔ IsPrincipalIdealRing (𝓞 K)`); Tau Ceti `IntegralLattice.IsMinkowskiReduced` (`TauCeti/LinearAlgebra/IntegralLattice/PosDef/Reduction.lean`; stated with the integral norm, which the README says it reads for a real Gram matrix).
- Cross-roadmap citations resolved: GeometryOfNumbersAndQuadraticArithmetic §5.1 (`IsLLLReduced`, on main) and IntegralLattices Layer 2, item 2G (on main); the citation of GlobalNumberFields is gone.
- Dependency check output: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; none set aside. No change outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives 15 `sorry` warnings and nothing else. The change touches three docstrings and no statement, so the elaborated signatures and the padding probe stand as in the previous review.
- The pull request's title and description read against this head: no sentence contradicted, no change left unstated.

Overlap check: read EllipticSurfacesAndUniruledness (open), ArithmeticStatisticsPartII, ArithmeticStatisticsPartI, ArithmeticStatisticsPartVI, HyperellipticCurves (main), as in the previous review, and for this change GeometryOfNumbersAndQuadraticArithmetic Layer 5 and IntegralLattices Layer 2; shared objects and owners unchanged (`ratFuncMapDegree`, `HasWeightAtMost`, Weierstrass data on `ℙ¹` → EllipticSurfacesAndUniruledness; binary quartics and their invariants → ArithmeticStatisticsPartI §0.3; `g₄`, `g₆`, `curveIJ`, cubic invariant, orbit parametrizations → ArithmeticStatisticsPartII §§1.5–1.7); LLL- and Minkowski-reduced bases are cited from their owners, not restated; nothing owned twice.

Source independence: changed passages only; 6 passages compared with 4 sources ([CFS], [Fi5m], [Fi5I], [CF]), none shared beyond the statement of [CFS], Proposition 5.6, which the mathematics forces; largest share [Fi], as in the previous review; the change adds, removes or reorders no layer, so the contents were not compared again.

Research link: Layers 1–2 are the invariant theory of Fisher (2008) and Cremona–Fisher–Stoll (2010); §2.7 is Fisher (2018); Layer 4 is the obstruction map of Cremona–Fisher–O'Neil–Simon–Stoll (2008) used in explicit n-descent; Layer 7 their minimisation and reduction. Rests on the README and on the texts read.

## Not verifiable

- [Si] Silverman, *The Arithmetic of Elliptic Curves* (§§0.1, 0.3, 2.2, 2.5, 5.4, 6.1): the sources service found no legal copy (previous review; not in a changed passage).
- [Mi] Miranda, *The Basic Theory of Elliptic Surfaces* (§§5.4, 6.1, 6.3) and [Ca] Cassels, *Lectures on Elliptic Curves* (§3.4): no legal copy found (previous review).
- [AKMMMP] (§3.3), [ARVT] (§2.5), [We] (§2.6): each resolves only to a paywalled page; the citations carry no theorem number.
- The remaining targets of the seeded sample lie outside the changed passages and were not read again; their rows are in the previous review.

## Source issues

- none

## For the human reviewers

- none
