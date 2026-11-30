# Review of DispersiveHarmonicAnalysis (pull request #3288 at d5e7c1a)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired. The fractional chain rule of §4.1 and its Lean statement now carry a majorant `G` of `F′` along segments, the estimate with `‖G(u)‖_{p₁}` is the true one, and the earlier counterexample stands in the text as a negative-control Check; the small correction on Coifman–Meyer's Théorème 1 and the format note on the Tau Ceti revision are repaired as well. There are no new findings, small corrections or format notes. A human should note that the most-cited source (Kenig–Ponce–Vega 1991) could not be read.

## Previous findings

- R01 — repaired: §4.1 (line 446) and `exists_isRieszDerivOf_comp_and_eLpNorm_le` now assume `|F′(τv + (1 − τ)w)| ≤ G(v) + G(w)` and conclude `‖D^s F(u)‖_p ≤ C‖G(u)‖_{p₁}‖D^s u‖_{p₂}`; §4.3 supplies `G(z) = (1 + α)|z|^α`.
- C01 — repaired: §2.2 (line 283) now describes Théorème 1 as for symbols smooth on `E × E`, possibly depending on `x`, with `(1 + |ζ|)^{−k}` bounds, and gives the reduction by dilation.
- N01 — repaired: the block naming declarations at a later Tau Ceti revision is replaced by one sentence referring to PDE Layer 8 (line 1149).
- Question on Théorème 1's range — settled: the printed page 179 has `1/p₁ + … + 1/p_n ≤ 1`, so `r ≥ 1` is right (the extraction had lost the `≤`).
- Question on the `L⁸` Airy estimate — answered in the text: §8.2 (line 862) now gives both routes with their orders.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.1 chain rule with `G`, README and Lean | smoothed indicator `u_ε`, `F = h(Re z)`, `s = 1/8`, `p = 2`, `p₁ = p₂ = 4`; `F = z²`; `v = w`; non-measurable `G` | `G(0) + G(1) ≥ sup|h′|`, so `‖G(u_ε)‖₄ ≥ sup|h′|` or `= ∞`; left side bounded; `G = 2|z|`; `G ≥ |F′|/2 ≥ 0`; lower-semicontinuous envelope `G_* ≤ G` keeps the bound | holds | none |
| §4.1 hypothesis is never vacuous | any `C¹` `F` | `G(z) = sup_{|ζ| ≤ |z|}|F′(ζ)|` works: the segment lies in the ball of radius `max(|v|, |w|)` | satisfiable for every `F` | none |
| §4.1 negative-control Check | bump in `[−ε/2, ε/2]`; scaling | `u_ε = 1` on `[0, 1]`, `0` off `[−ε, 1+ε]`; transition measure `2ε`; `(1+ε)^{−1/8+1/4} = (1+ε)^{1/8}`; `s p₂ = 1/2 < 1` | true | none |
| §4.1 special forms | `G = L|F′|`; `|F′| ≤ K|z|^α`, `α = 0` | `|τv + (1−τ)w|^α ≤ max(|v|, |w|)^α ≤ |v|^α + |w|^α`; `α = 0`: `K ≤ 2K` | holds | none |
| §4.3 power nonlinearity | `α > 0` | singular values of `F′(z)`: `(1+α)|z|^α`, `|z|^α`; `‖G(u)‖_{p₁} = (1+α)‖u‖^α_{αp₁}` | follows from §4.1 | none |
| §2.2 citation of Théorème 1 | `m(δζ)(1 − χ(ζ))` | `|D^k[m(δ·)](ζ)| = δ^k|D^k m(δζ)| ≤ A|ζ|^{−k}`, uniform in `δ`; printed range `p_j ∈ (1, ∞)`, sum `≤ 1` | matches CoifmanMeyerAIF lines 86–101 and the page image | none |
| §8.2 `L⁸` Airy estimate | `θ = 2/3`; `θ = 1/2` | `D^{1/6}W f ∈ L⁶_{t,x}`: `1/6 − 1/8 = 1/24` in `x`, `1/24` in `t` = `1/8` in `x`, total `1/6`; `L⁸_t L⁴_x`: `1/4 − 1/8 = 1/8` | both routes close | none |

The rows for the untouched statements stand as in the previous review, of `608a80c`.

- Source locators checked against the text: 2 (KillipVisan line 7020, Lemma A.11, p. 107; CoifmanMeyerAIF lines 86–101, Théorème 1, p. 179, also read on the page image).
- Cross-roadmap citations resolved on main: PDE §8.1 (its time-pairing argument with decay `|t − s|^{−σ}` and "fractional time integration (Hardy–Littlewood–Sobolev)", PDE README lines 3148–3152, 3182), which the changed §8.2, the Layer 8 dependencies and the supplier contract now cite in place of a Tau Ceti declaration.
- Consumers read at their open heads: NonlinearSchrodingerEquations (contract for §4.1 and §4.3) and SemilinearWaveEquations (§2.3 route and contract) both state §4.1 with the majorant `G`, as this head does.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: 13 `sorry` warnings, nothing else.
- Elaborated type of the changed theorem compared with §4.1: binders `F`, `G`, the segment bound over `τ ∈ Set.Icc 0 1`, and `eLpNorm (fun x ↦ G (u x)) p₁`; no binder lost, generality equal. The statement cannot close in one tactic.
- Pull request text: the Layer 4 bullet already says "whose derivative is bounded along segments"; no sentence contradicts this head. No change outside the roadmap folder.

Overlap check: read NonlinearSchrodingerEquations, SemilinearWaveEquations, PDE, IncompressibleFluids, YangMillsConnectionsAndCaloricGauge; NonlinearSchrodingerEquations and SemilinearWaveEquations consume §1.1, §1.2, §3.1, §4.1, §4.3 from here (owner: this roadmap); PDE owns the dyadic blocks, Calderón–Zygmund theory, the time-pairing argument and Strichartz estimates, cited here; IncompressibleFluids §3.3 keeps the `p = 2` product and commutator estimates; nothing else shared.

Source independence: changed passages only; 2 passages compared with 2 sources (KillipVisan, CoifmanMeyerAIF), none shared beyond formulas; largest share Kenig–Ponce–Vega 1991, about 12 of 80 locators, text and contents not readable; no layer added, removed or reordered.

Research link: Layers 3, 4 and 9 are the fractional calculus and bilinear Strichartz estimates that Killip–Visan (2013) and Colliander–Keel–Staffilani–Takaoka–Tao (2008) use for critical nonlinear Schrödinger equations; Layer 8 is Kenig–Ponce–Vega (1991) for Korteweg–de Vries; README "Downstream consumers" and KillipVisan Appendix A, §4.

## Not verifiable

- §4.1's sentence that Christ–Weinstein, Proposition 3.1, states the estimate with no bound along segments: the paper is paywalled; only Killip–Visan's restatement of it (Lemma A.11) was read.
- §8.2's "Theorem 2.4, p. 40, and its proof" for the `θ = 2/3` route: Kenig–Ponce–Vega 1991 could not be read; the route was checked by computation only.
- The items of the previous review's list stand unchanged (Kenig–Ponce–Vega 1991, Stein, Muscalu–Schlag, Grafakos–Torres, Mitsis, Constantin–Saut, Kenig–Stein, Tomas, Kato–Ponce, Agmon–Hörmander and the other paywalled texts).

## Source issues

- **Error** in KillipVisan at Lemma A.11, p. 107 of the authors' copy: the source says the fractional chain rule holds for every continuously differentiable function with no further condition; it should be restricted by a bound on the derivative along segments in terms of a majorant at the endpoints; affects a stated result.

## For the human reviewers

- Not tested: the source with the largest share of locators, Kenig–Ponce–Vega, *Indiana Univ. Math. J.* 40 (1991), about 12 of 80, could not be read; wording and arrangement were not compared with it.
- Licence: Killip–Visan was read from a file on one author's university page (the sources service accepted it as an author page).
