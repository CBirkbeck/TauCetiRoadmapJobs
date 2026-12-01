# Review of ExponentialRieszBasesAndKadec (pull request #3378 at 339fbfe)

**Verdict:** accepted

**Summary.** Accepted: no finding. All nine theorems, their constants and every Check were recomputed and hold, and the cited statements were read at their locators in the four sources. There is one small correction (the route of 1.1 is not Heil's, and the page range of his proof is short by one page) and one format note (the classical primary papers are not in the references); neither blocks. Two points are left for the human reviewers: the main source is a 2026 preprint, and three outside Lean developments are described in the README that this review did not open.

## C01 — The route of 1.1 is not "the same route" as Heil's, and his proof of (d) ⇒ (a) is on p. 78

In 1.1 (README line 73) the sentence "the statement here allows any index type, with the same route" misdescribes both texts. Heil's proof of (d) ⇒ (a) (Theorem 11.9, p. 78; [H] text, lines 3760–3797) starts from an orthonormal basis of `H` indexed like the given sequence and defines `S x = ∑ ⟨x, eₙ⟩ xₙ`. For an arbitrary index type no Hilbert basis indexed by `ι` is available before the theorem is proved, and the README's route rightly does something else: it builds the synthesis operator on `ℓ²(ι)` and obtains the Hilbert basis from the polar decomposition `V = U P⁻¹`. A reader who opens Heil to follow "the same route" finds a different argument that does not cover the stated generality.

Smallest change: replace "with the same route" by a clause such as "Heil's proof of (d) ⇒ (a) (p. 78) starts from an orthonormal basis indexed by the same sequence; for a general index type the route below constructs it". The proof of Theorem 11.9 runs to p. 78, so the range "(pp. 75–77)" in the References would read "(pp. 75–78)".

## N01 — The references do not list the primary papers

The headline theorems are credited only through a 2026 preprint and a 2023 survey. Both contain proofs, so the statements are supported, but a reader looking for the original results finds no entry. The references would be more useful with Kadec's 1964 note (the entry [8] of [AA]), Ingham's and Paley–Wiener's originals and Young's book, cited by locator as paywalled texts.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 `IsRieszBasis`, `isRieszBasis_iff` | `E = 0` with `ι` empty / nonempty; `ι` empty, `E ≠ 0`; `(e₁, e₁+e₂)`; `eₙ/(n+1)`; even unit vectors | both sides true / false / false; Gram eigenvalues `(3±√5)/2`; ratio `(n+1)⁻²` → no `A`; span not dense | iff holds both ways; Heil 11.9 (a)⇔(d) read |
| 1.2 `paleyWiener_stability` | `X = 0`; `x=1,y=0,r=1` in ℂ; `y=(1±r)x`; shift `eₙ+εe_{n+1}` | norms 0 ≤ bounds; hypothesis holds, no `T`; `‖T‖=1+r`, `‖T⁻¹‖=(1−r)⁻¹`; `r=ε`, `∑ε=∞` | true; route rederived (`S₀` well defined, `T=1−S`) |
| 2.1 `ingham_upper` | `T=0`; one frequency; integers `T=π`; `{0,1}`, `a=(1,−1)`, `T=3π/2`; 3000 random separated families | `0 ≤ 4π/γ`; `2T ≤ 4T+4π/γ`; `2π ≤ 8π`; `22.85 ≤ 62.83`; 0 violations | true; `ĥ(1/2)=1/2`, `g(0)=1/2`, `(2π/γ)·2(S+1)=4T+4π/γ` |
| 2.2 `ingham_lower` | same pair at `T=3π/2`; `T↓π/γ`; equal frequencies; one frequency; random families | `8.61 ≤ 22.85`; bound → 0; `P=0` vs positive bound; `2x ≥ (π³/4)(1−π²/x²)`; 0 violations | true; `Ĝ=π²(S²−4ξ²)ĥ²`, `G(0)=(π²/2)(S²−1)`, `Ĝ≤4S²` |
| 3.1 `kadec_estimate` | `L=0`; `L=1/4`; `s={0}`, `λ₀=1/4`; random `λ`, 25 terms, `L=0.1, 0.2, 0.25` | `0=0`; constant 1; ratio² `2−4√2/π=0.199`; max ratio 0.222, 0.455, 0.573 vs `r`=0.358, 0.779, 1 | true; `βₗ`, `γₗ` recomputed; sums `sinc−cos`, `sin` |
| 3.2 `kadec_one_quarter` | `L=0`; constant shift; `L=1/8`; random `λ` | `A=B=2π`; `2π` between bounds; `(cos−sin)²=1−√2/2`; quotient in [0.72,1.28] ⊂ [0.049,3.16] at `L=0.2` | true; [AA] Thm 1.1 ×2π; [B] Thm 6.2 at `d=1` |
| 3.3 `not_isRieszBasis_quarter` | `N=1,2,5,50,400` by Gram matrix | `‖·‖²` = 5.4832, 5.0630, 4.4286, 3.0387, 2.2481 = `2π−2S_N/H_N` each; `S_1=2/5`; `∑|c|²=1` | true; `∫∫ ≥ π log(N+1) − 8G_Catalan` ≥ `π log(N+1) − 8` |
| 4.1 `kadec_sampling` | `λₙ=n`; `f=sinc`, `λₙ=n+a` | constants 1, SDFA 6.2 at `B=1/2`; `∑ sin²(πa)/(π²(n+a)²)=1` | true; `⟨e_{−λ},g⟩=2πf(λ)`, `A·2π/4π²=(cos−sin)²` |
| 4.2 `kadec_interpolation` | `λₙ=n`; constant data | SDFA 6.4 at `B=1/2`; not square-summable, excluded by 4.1 | true; `f(λ_m)=(1/2π)⟨y_{−m},x⟩=c_m` |
| `expL2`, Conventions | `a=b`, `a≠b` | `‖e_r‖²=2π`; `⟨e_a,e_b⟩=2 sin(π(b−a))/(b−a)` | matches Lean body on `Ioc (−π) π` |
| `IsBandLimited` | compared with SamplingAndDiscreteFourierAnalysis `Suggested.lean` line 140 | identical body | cited owner, copy stated |

- Source locators checked against the text: 13 ([H] Def 11.1, Thm 11.9, Thm 7.6, (7.4); [AA] Thm 1.1, Lemmas 2.2–2.3, proof of 1.3 p. 5, Remark pp. 7–8, Thm A.1, Appendix A; [JS] Prop 2.1, Prop 2.2 with (2.3), Thm 2.3 / Prop 2.4; [B] Thm 6.2).
- Library declarations opened at the pin: 32 Mathlib names of the supplier contracts by `#check` (all resolve; `GeneralSchauderBasis` is Mathlib's), Tau Ceti `GeneralSchauderBasis.map` (`Bases/Map.lean` line 32), `smallPerturbationEquiv` (`Bases/Perturbation.lean` line 60), `InnerProductSpace/Frame.lean`.
- Cross-roadmap citations resolved on main: 6 (SamplingAndDiscreteFourierAnalysis 6.1, 6.2, 6.4; DiracScatteringAndNonlinearFourierTransform §2.7; ClassicalApproximationSpaces CA-D02; BanachSpaceTheory §3.1).
- Elaboration: `Suggested.lean` elaborates with nine `sorry` warnings and nothing else. Signatures: the 12 elaborated types compared with the README statements, no binder lost, nothing changed. One-tactic probe: none of the nine theorems closes.
- Automatic checks: all passed on this head; dependency check `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no change outside the folder.
- Duplication: no `RieszBasis`, Kadec, Ingham or Paley–Wiener stability declaration in the pinned Mathlib or Tau Ceti; no other roadmap, open or on main, states them.
- Overlap check: read PowerSpectraAndWienerKhinchin, FastAndNonequispacedFourierTransforms, SamplingAndDiscreteFourierAnalysis, BanachSpaceTheory, ClassicalApproximationSpaces; shared: band-limited functions, owner SamplingAndDiscreteFourierAnalysis §6.1 (cited here); the summable small perturbation theorem, owner BanachSpaceTheory §3.1 (cited, 1.2 is a different hypothesis).
- Headline theorems: Riesz characterisation, Paley–Wiener stability, Ingham upper and lower, Kadec's theorem with sharpness, sampling and interpolation; all statable and stated; no padding.

Source independence: 15 passages compared with 4 sources, none shared; largest share [AA], 6 of 14 locators; contents compared with [AA] (introduction, preliminaries, proof of the main theorem, appendix): independent.

Research link: Layers 3–4 state Kadec's 1/4 theorem (1964) and its sharpness, which Alemany–Asipchuk 2026 extend to unions of intervals and Bailey 2010 to several dimensions; Layer 2 is Ingham's inequality as surveyed by Jaming–Saba 2023; rests on the README's sources, read.

## Not verifiable

- The README's description of three outside Lean developments (lean-CKMA, atlas-lean, the Meyer-spaces repository; lines 490–526) and the sentence that none proves Kadec's theorem or 1.2: the repositories were not opened.
- [JS] was read from the text layer of the arXiv PDF, whose symbols are glyph-coded; statements and constants were legible, some displayed formulas only in part.

## Source issues

- **Misprint** in [H] at Theorem 11.9, proof of (a) ⇔ (c), p. 76: the source says the argument ends by concluding that (a) holds iff (d) holds; it should be iff (c) holds; affects nothing.
- **Misprint** in [JS] at Proposition 2.1, proof, p. 5: the source says the transform of `g = h ∗ h` is at most 1/4 on `[−1/2, 1/2]`; it should be at least 1/4, as the next display uses; affects nothing.
- **Misprint** in [JS] at Proposition 2.1, proof, p. 5: the source says `h(x)` is `cos πt` for `|x| ≤ 1/2`; it should be `cos πx`; affects nothing.
- **Gap** in [JS] at Proposition 2.2, pp. 5–7: the source says `C(T) = 3π²/64` for `T ≥ 2`; its proof gives `3π²/(32T)` for `2 ≤ T ≤ 6`, which is `π²/64` at `T = 6`, so only `π²/64` is proved; affects nothing.
- **Misprint** in [B] at Theorem 6.2, p. 16: the source says the exponentials are normalised by `1/(2π)^d`; it should be `1/(2π)^{d/2}`, as in its Theorem 3.3; affects nothing.

## For the human reviewers

- Scope: the source with most locators, [AA] (arXiv:2611.33606v1), is an unrefereed preprint of November 2026 carrying an AI-assistance declaration; the theorems it is cited for are classical (Kadec 1964, Young's book), not cited in the README.
- Licence: README lines 495–523 say atlas-lean and the Meyer-spaces repository each define an `IsRieszBasis`, and lean-CKMA states `kadec_oneQuarter`; `Suggested.lean` has `IsRieszBasis` and `kadec_one_quarter`. The repositories were not opened; atlas-lean's licence is given only as "its own".
