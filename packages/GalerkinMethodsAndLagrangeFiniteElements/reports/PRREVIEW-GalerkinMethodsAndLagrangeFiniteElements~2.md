# Review of GalerkinMethodsAndLagrangeFiniteElements (pull request #3234 at 6cc94c4)

**Verdict:** needs changes

**Summary.** Changes are needed for one finding, which the last repair introduced: with `1 ≤ s` dropped, the `L²` rate of 6.3 now admits degree `k = 0`, where it is false (the discrete space is `{0}` and the bound would force `u = 0`). The previous finding on the converse of Fortin's criterion is repaired, and so are the four small corrections and the two format notes of the previous review. There is one small correction, not blocking. The questions left for a human are unchanged: the licence of the author's earlier formalisation and the paywalled books.

## R01 (P1) — The `L²` rate of 6.3 is false at `k = 0`, `s = 0`, which the statement admits since `1 ≤ s` was dropped

Before the change `1 ≤ s ≤ k` forced `1 ≤ k`. Now `exists_galerkin_L2_rate` (`Suggested.lean` line 702) assumes only `s ≤ k`, and the README bullet (line 609, "with the hypotheses of the rate in 6.2", which are now `s ≤ k`, shape regularity and connected stars) says the same; neither has `1 ≤ k`, although the Aubin–Nitsche statement the route goes through (`exists_aubinNitsche`, line 688) does. An implementer is asked to prove a false statement.

Counterexample: `d = 1`, `Ω = (0, 1)`, `A = 1` (`λ = Λ = 1`), `f = 1`, `u = x(1 − x)/2`, `T n` the uniform mesh with `n + 1` cells, `k = s = 0`. Adjoint `H²` regularity holds (`z'' = −g`, so `|z|_{2,2} = ‖g‖`), the family is shape regular (`h_K = ρ_K`) with connected stars, and `w = u` is admissible since `Wkp.firstOrder 0 w = w` (`TauCeti/Analysis/Sobolev/Wkp/Basic.lean` line 204). A continuous function that is constant on each cell is constant on `[0, 1]`, and a constant in `H¹₀(0, 1)` is zero (the README's own Check of 4.1, line 410, describes this space), so `lagrangeSubmoduleW1p0 Ω 2 (T n) 0 = ⊥` and `u_h = 0`. The claim reads `‖u‖_{L²} ≤ C h |u|_{1,2}`, that is `0.0913 ≤ C · 0.2887 / (n + 1)` for all `n` (`‖u‖² = 1/120`, `‖u'‖² = 1/12`), false once `n + 1 > 3.17 C`.

For `k ≥ 1` and `s = 0` the statement is true (Aubin–Nitsche, then Céa with `v = 0`), and the energy rate of 6.2 is true at `k = s = 0` as well (Céa with `v = 0`). Smallest change: add `(hk : 1 ≤ k)` to `exists_galerkin_L2_rate` and "and `1 ≤ k`" to the README bullet. The instance above would serve as a negative-control Check in 6.3.

## C01 — The Aubin–Nitsche bullet of 6.3 does not state `1 ≤ k`, which its Lean statement assumes and needs

The README bullet (line 605) lists adjoint `H²` regularity, shape regularity and connected stars; `exists_aubinNitsche` also has `hk : 1 ≤ k`. The instance of R01 shows the hypothesis is needed (`u_h = 0` gives `‖u‖ ≤ C h ‖∇u‖`). Add "for `1 ≤ k`" to the bullet, so that prose and signature agree.

## Previous findings

- R01 — repaired: "for `X` and `Y` finite-dimensional, if the test space `H` is an inner product space …"; the proof route names the finite dimension, and the `ℓ²` counterexample is a negative-control Check (recomputed, true).
- C01 — repaired: `[CompleteSpace H]` and `[FiniteDimensional ℝ Xh]` are gone from the two Lean statements; both remain true (rows below).
- C02 — repaired in 6.2 (the Check is now the failing control `s = 2`, `k = 1`, values recomputed; `s = 0` is a remark), but dropping `1 ≤ s` from the `L²` rate as well made it false at `k = 0`: R01 of this report.
- C03 — repaired: "PDE §1.6 for the trace in the converse" in the `*Needs:*` line of 4.2 and "§1.6: the trace on a Lipschitz domain, applied to a single cell" under From PDE; PDE §1.6 on main has the trace.
- C04 — repaired: "Approximation by polynomials in `W^{k,∞}` on a Lipschitz domain that is not convex".
- N01 — repaired: "for `α : LatticeIndex d k`, the subtype of `Finset.Nat.antidiagonalTuple (d + 1) k`", as the Lean `abbrev` has it.
- N02 — repaired: the heading is gone and the module docstring says what the `#check` lines pin.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.2 `exists_fortin_of_infSup` (README form, new Check) | `V=X=ℝ`, `H=ℓ²`, `Y` finitely supported, `A v w = v⟪h,w⟫`; nonlinear `P` | `α=‖h‖=‖A‖`; `w=h`: `⟪h,Ph⟫=‖h‖²`, `‖Ph‖≤‖h‖` force `Ph=h∉Y`, linear or not | README now true; Check true | none |
| 1.3 `norm_sub_le_of_infSup_of_hilbert` without completeness | completion `Ĥ`; `X=H`; projector along `e₁+e₂` | `P̂` idempotent with range `X`, `‖I−P̂‖=‖P̂‖`; `X=Ĥ` gives `u=u_h`; `√2=1.4142` both | true | none |
| 1.4 `norm_sub_le_strang_energy` without finite dimension | `Xh=⊥`; `Xh` dense in `ℓ²`; `Xh=span e₁`, `u=(1,1)`, `u_h=(2,0)` | `‖u‖≤‖u‖+0`; `d=0`, `s=‖u−u_h‖`; `√2 ≤ 1+1`; in general `‖u−u_h‖²=d²+s²` | true | none |
| 6.2 `exists_galerkin_rate` without `1 ≤ s` | `s=0`, `k≥1`; `s=k=0`; `k=1`, `s=2`, `sin πx` | `‖∇(u−u_h)‖ ≤ (Λ/λ)‖∇u‖` (Céa, `v=0`) in both; errors × `n²` = `16.08, 32.21, 64.46, 128.93` | true; `s ≤ k` needed | none |
| 6.3 `exists_galerkin_L2_rate` without `1 ≤ s` | `s=0`, `k≥1`; `k=s=0` on `(0,1)`, `f=1` | `‖e‖ ≤ Ch‖∇e‖ ≤ Ch(Λ/λ)‖∇u‖`; `u_h=0`, `0.0913 ≤ C·0.2887/(n+1)` fails | false at `k=0` | R01 |
| 6.3 `exists_aubinNitsche` (README bullet) | `k=0` on `(0,1)` | same instance: `‖u‖ ≤ C h ‖∇u‖` fails; Lean has `1 ≤ k` | Lean true; prose lacks `1 ≤ k` | C01 |
| 4.2 converse, supplier line | PDE §1.6 on main | heading "1.6 Lipschitz domains, graph measure, trace, extension and Rellich" | citation resolves | none |

The rows for the untouched statements stand as in the previous review, of `6e7cadb`.

- Source locators checked against the text: 2 (ErnGuermondII line 1266, Lemma 26.9: the converse with a linear idempotent operator and constant `α_h/‖a‖`, proof at lines 1290–1298; ErnGuermondII lines 1123–1124, Section 26.1: the discrete spaces are finite-dimensional).
- Library declarations opened at the pin: `TauCeti.Wkp.firstOrder`, `firstOrder_zero` (`TauCeti/Analysis/Sobolev/Wkp/Basic.lean` 195, 204).
- Cross-roadmap citations resolved: PDE §1.6 on main; the open roadmaps MixedAndNonconformingFiniteElements, EigenvalueApproximationAndAdaptiveFiniteElements and ParabolicAndSpectralGalerkinMethods cite §§1.1–6.3 of this roadmap, all present at this head under those numbers.
- Dependency check: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed on this head.
- Elaboration: 42 `sorry` warnings, no error, no other warning. One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy for the four changed theorems: none closes.
- Pull request text read against the head: 42 admitted statements as stated; no sentence contradicted, and the change (hypotheses of four statements) removes nothing the text names.
- Overlap check: read MixedAndNonconformingFiniteElements, EigenvalueApproximationAndAdaptiveFiniteElements, ParabolicAndSpectralGalerkinMethods, SecondKindIntegralEquations, SobolevPolynomialApproximation; nothing shared (the three finite-element roadmaps cite this one for meshes, Lagrange spaces and Layer 1 and keep local copies of its definitions in their own namespaces; this roadmap is the owner).

Source independence: changed passages only: 2 passages compared with 1 source (ErnGuermondII), none shared; largest share ErnGuermondII, 21 of 64 locators; the arrangement was not compared again (no layer added, removed or reordered). BrennerScott, HanAtkinson, BoffiBrezziFortin and DiPietroErn could not be read.

Research link: Layers 1 and 5 are the stability and approximation results that the analyses of mixed methods (Boffi–Brezzi–Fortin 2013), discontinuous Galerkin methods (Di Pietro–Ern 2012) and conforming elliptic approximation (Ern–Guermond 2021, chapters 26 and 32) rest on; README "Downstream consumers" and ErnGuermondII.

## Not verifiable

- The printed page of Section 26.1 of Ern–Guermond II ("p. 28"): the authors' open deposit is paginated differently from the Springer print; section and lemma numbers agree.
- Brenner–Scott (5.4.4) and (5.4.8), cited for the two rates whose hypotheses changed: paywalled.
- Ownership against open pull requests was checked by search of their READMEs and Lean files for meshes, Lagrange spaces and the Layer 1 results.

## Source issues

- none

## For the human reviewers

- Licence: the README's "Prior formalization" section says the author's repository `bjbraams/lean-NASC` (`NASC/Galerkin.lean`) proves five Layer 1 targets "in forms close to those here"; that repository and its licence were not read.
- Not tested: Brenner–Scott (19 of 64 locators), Han–Atkinson, Boffi–Brezzi–Fortin and Di Pietro–Ern are paywalled; their wording and locators were not compared. The largest share, ErnGuermondII (21), was read.
