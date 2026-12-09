# Review of CapacityAndFinePotentialTheory (pull request #4871 at 80541af)

**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired and the repairs introduce no new problem. Keldysh's stability theorem of §7.2 now carries the true criterion (no harmonic measure charges the points of `∂Ω` where `ℝⁿ ∖ Ω̄` is thin), with a route that was checked step by step, and the six theorems added to `Suggested.lean` are true as stated, elaborate, and are not closed by one tactic. Two small corrections and one format note are carried over from the previous review, none blocking; three facts are left for the human reviewers.

## C01 — Most results still carry a chapter or no locator

A reader still cannot check most statements against a source in minutes. This head adds the theorem numbers for §§7.3, 10.2 and 10.3; the other places cite chapters only ("Armitage–Gardiner, Chapter 5"), and §§1.1–1.3, 2.1, 3.1, 3.3, 4.1, 4.2, 4.4, 5.3, 6.1, 7.2, 8.1, 11.1, 12.1 and 12.2 name no source at their statements. The description says so itself.

For §12.3 (lines 1519 and 1526) the numbers read in the previous review were not taken up: the isolated regular point is Miller's Theorem 3 (ellipticity ratio below `1/(n − 1)`, which is `b > n − 2` there), and "regular for the Laplacian and irregular for some `L`" is his Theorem 5 (`n = 3`).

## C02 — `greenCapacity_closedBall` computes one value and its name stands in a Check

The first Check of §3.2 (line 393) still carries the Lean name, and the theorem computes the capacity of a ball. As a target it is a normalisation test, not a headline. If it is kept as the test that pins `−ΔΦ = δ₀` with no further factor, its docstring could say so, and the name would move from the Check to a bullet of §3.2.

## N01 — Pull-request numbers, links and a library revision stand in the text

Twelve places cite "PR 3027", "PR 3343" or a pull-request link (lines 53, 105, 284, 1576, 1586, 1615, 1623, 1625, 1629, 1747, 1756, 1768), and six say "from revision `f98bd9c3c20` on" (lines 425, 444, 816, 833, 1633, 1735). A reader a year from now cannot use either. Cite the roadmap and its section (PDE §3.2a, NewtonianPotentialAndKelvinTransform §1.2), and state the Tau Ceti contract by declaration and file alone.

## Previous findings

- R01 — repaired: §7.2 now reads "exactly when no `ω_x`, `x ∈ Ω`, charges the set `N` of points of `∂Ω` at which `ℝⁿ ∖ Ω̄` is thin. This holds when `Ω` is stable"; the route and a fourth Check were rewritten to match.
- R02 — repaired: `isGreenian_iff_not_isPolar_compl`, `exists_quasiContinuous_ae_eq`, `sobolevCapacity_setOf_ne_eq_zero`, `rieszCapacity_one_eq_outerGreenCapacity`, `besselCapacity_one_eq_sobolevCapacity` and `exists_ellipticGreenFunction_le` are stated; the docstring's reason for Layer 10 is gone.
- C01 — partly repaired: Deny's Théorème 5 (§7.3), Littman–Stampacchia–Weinberger's Corollary (9.1) and Theorem (7.1) (§10.2), Stampacchia's Définitions 9.1, 9.2 and Théorèmes 9.1, 9.4 (§10.3) are cited; the rest is C01 above.
- C02 — repaired: `besselCapacity` and `rieszCapacity` (with the two kernels and `kernelCapacity`) now serve the two identifications of §8.2.
- C03 — repaired: §8.1 names `D1p0 volume ⊤ 2` with `D1p0.sobolevEmbeddingL`; the `*Needs:*` line and "From Tau Ceti" list them and `PDE.UniformlyEllipticOn`.
- C04 — not repaired: line 393 still reads "`cap(B̄(0, r)) = (n − 2)σ_{n−1}r^{n−2}` (`greenCapacity_closedBall`)"; written again as C02 above.
- N01 — not repaired: written again as N01 above.
- N02 — repaired: §§10.1–10.3, the Dependencies of Layer 10 and "From TauCetiRoadmap.PDE" list PDE §4.1.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §7.2 stability criterion | general `Ω`; stable `Ω`; `ω_x(N) > 0` | `ε_x` = sweep of `ω_x` onto `A`; `δ_ξ` fixed iff `A` not thin at `ξ`; `ε_x(N) = 0` | both directions hold | none |
| §7.2 route | `A ⊆ ℝⁿ ∖ Ω`; ball potential, `n ≥ 3` | `R̂^A_u ≤ R̂^{ℝⁿ∖Ω}_u ≤ u = R̂^A_u`; off `B(q, 3ρ)` potential `≤ 3^{2−n} ≤ 1/3`, so `R̂^A_s(ξ) < 1` | each step holds | none |
| §7.2 fourth Check | `Ω = ⋃ B(c_j, r_j/2)`, `ℝ³` | series `≤ C Σ 4^{−j}‖c_j‖ < ∞`; shell `r_j/2 < ‖y − c_j‖ < r_j` exterior, so not thin on `S(c_j, r_j/2)` | true | none |
| `isGreenian_iff_not_isPolar_compl` | `Ω = ∅`, `ℝ²`, `ℝ² ∖ {0}`, unit disc | `∅`: Greenian, `ℝ²` not polar; `ℝ²`: no minorant of `−log`, `∅` polar; disc: constant `−(2π)⁻¹ log 2` | iff holds on all four | none |
| `besselCapacity_one_eq_sobolevCapacity` | open `U`; `A = ∅`, `univ`; kernel at `0` | minimiser has `(1 − Δ)u = μ ≥ 0`, `f = G₁ ∗ μ ≥ 0`, `‖f‖₂ = ‖u‖_{H¹}`; `0 = 0`, `⊤ = ⊤`; junk value on a null set | equal | none |
| `rieszCapacity_one_eq_outerGreenCapacity` | constants; ball; `Ω = univ`; `A = univ` | `c_{n,2} = Γ((n−2)/2)/(4π^{n/2}) = 1/((n−2)σ)`; both `(n−2)σr^{n−2}`; minorant sup `0` (Liouville); `⊤ = ⊤` | equal | none |
| `exists_quasiContinuous_ae_eq` | representative undefined on a polar set | extend by `0`; enlarge `G` by an open set of small capacity around it | true | none |
| `sobolevCapacity_setOf_ne_eq_zero` | `v = w`; `v`, `w` differing at one point, `n ≥ 2` | `∅`: `0`; point: capacity `0` | true (Kilpeläinen) | none |
| `exists_ellipticGreenFunction_le` | `lam ≤ 0`; `Ω = ∅`; `a = 1`; `x = y` | predicate has `0 < lam ∧ lam ≤ Lam`: vacuous; no `y`; `g = G_Ω ≤ Φ`, `K = 1/((n−2)σ)`; `0^{2−n} = 0` on a null set | true; `K` before `Ω`, `a` | none |
| §8.1 `D1p0 volume ⊤ 2` | signature at the pin; exponent | `D1p0 mu Omega p`; `1/p⋆ + 1/n = 1/2` gives `p⋆ = 2n/(n−2)` | agrees | none |
| §§7.3, 10.2, 10.3 locators | numbers against the previous review's reading | Deny Théorème 5; Corollary (9.1), Theorem (7.1); Définitions 9.1, 9.2, Théorèmes 9.1, 9.4: identical | agree | C01 |

The rows for the untouched statements stand as in the previous review, of `7e84ec7`.

- Library declarations opened at the pin (`2fd255d`): `TauCeti.PDE.UniformlyEllipticOn` (`TauCeti/Analysis/PDE/Ellipticity/Basic.lean`; includes `0 < lam`, `lam ≤ Lam`, the bilinear upper bound, pointwise on the set); `TauCeti.D1p0`, `TauCeti.D1p0.sobolevEmbeddingL`, `TauCeti.D1p0.hasWeakFDerivOn_sobolevEmbeddingL` (`TauCeti/Analysis/Sobolev/D1p0/Basic.lean`).
- Elaboration: `Suggested.lean` elaborates with 40 `sorry` warnings and nothing else; no `set_option`, no `lemma`, no sorried data. The six new theorems were tried with `rfl`, `simp` and `infer_instance` on a copy: none closes. Their elaborated types were compared with the README statements: no lost binder, generality equal (`n = 2` fixed for the planar criterion, `3 ≤ n` for the Riesz identification and the Green function).
- Dependency check: `depcheck: 34 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the roadmap folder.
- Automatic checks: one failed, on form (pull-request numbers in the README, N01). The header's `import Mathlib` is noted and is not a remark.
- The description was read against this head: seven Tau Ceti imports, 32 definitions and 40 theorems, all as it says; its list of theorems contains the six new ones; no sentence is contradicted.
- Overlap check: read NewtonianPotentialAndKelvinTransform, PDE (main and its open revision), ProjectionsSlicesAndKakeya, ComplexHessianEquations; nothing shared. A search of the open roadmaps and of main for quasi-continuity, the Bessel capacity, Greenian sets and the Grüter–Widman Green function found no other owner.

Source independence: changed passages only; 4 passages compared with 3 sources through the previous review's reading (Deny; Littman–Stampacchia–Weinberger; Stampacchia), none shared; largest share Armitage–Gardiner, 5 of the 12 chapter locators, not read (paywalled); the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Classical potential theory of Wiener (1924), Frostman (1935), Keldysh (1941), Martin (1941) and Choquet (1953–54), as used in elliptic PDE by Littman–Stampacchia–Weinberger (1963), Stampacchia (1965), Hedberg (1972) and Grüter–Widman (1982); rests on the README's references and on the four texts read.

## Not verifiable

- Stampacchia (§10.3): the request by DOI returned another, eleven-page document, so the new locator was not read again; it is the one the previous review read in the text.
- Deny (§7.3) and Littman–Stampacchia–Weinberger (§10.2): not fetched again; the new locators are those the previous review read.
- Keldysh (1941): not located in an open repository; the corrected criterion of §7.2 was checked by the argument in the table, not against Keldysh's text.
- Armitage–Gardiner, Adams–Hedberg, Kilpeläinen, Grüter–Widman: paywalled or not classifiable; the six new Lean statements were checked from the mathematics.

## Source issues

- none

## For the human reviewers

- Layer 1 rests on PDE §3.2a and §3.4a, which exist only at the head of the open revision #3027 of the PDE roadmap, and Layers 1, 4, 11, 12 on the new roadmap of #3343; the description names both.
- `TauCetiRoadmap/CapacityAndFinePotentialTheory/README.md` line 1639 names the public formalisation lean-CKMA (Apache-2.0 header). Its `Capacity.lean` at `a3d5c53` shares one name, `newtonianPotential`, with a different type; the other names and statements differ.
- Not tested: Armitage–Gardiner, the source with the largest share of the locators, was not read (paywalled); wording and arrangement were not compared with its text. The description states that the locators were not checked against the sources, except those of §§7.3, 10.2 and 10.3.
