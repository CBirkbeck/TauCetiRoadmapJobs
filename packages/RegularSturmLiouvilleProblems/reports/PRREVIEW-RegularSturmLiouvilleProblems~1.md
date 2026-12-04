# Review of RegularSturmLiouvilleProblems (pull request #3530 at b4a17f3)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of Layers 1–3 was recomputed on its Checks and on degenerate cases, every locator into Teschl's Chapter 5 was read at its printed page, and the two places where the README departs from the source (the equality case of the angle comparison, and the comparison line in the limit at `−∞`) are departures the source needs: the first is an error of the book, the second is in the author's errata list. There are two small corrections and two format notes, none blocking. Two points are left for the human reviewers: every locator is into one textbook chapter, and the credits to four public Lean repositories were not compared with those repositories.

## C01 — The uniqueness lemma is cited in the wrong Mathlib file

In the supplier contracts (From Mathlib, line 714), `ODE_solution_unique_of_mem_Icc_right` is placed in `Mathlib/Analysis/ODE/Gronwall.lean`. At the pin it is declared in `Mathlib/Analysis/ODE/ExistUnique.lean`; `Gronwall.lean` holds `norm_le_gronwallBound_of_norm_deriv_right_le`, so the "(same file)" of the next bullet is right only for the file name as printed. An implementer who opens the cited file does not find the lemma. Give `ExistUnique.lean` for the first bullet and `Gronwall.lean` by name for the second.

## C02 — The README does not say that the source assumes `p ∈ C¹` and the targets do not

Teschl's standing assumption for the chapter, (5.45) on p. 153, is `r, q` continuous and `p` continuously differentiable; his domain (5.54) is `C²` functions. Every target here assumes `p` only continuous and replaces the domain by "`u` and `p u′` continuously differentiable". The Summary says "`p` needs no derivative", but nowhere is it said that this is wider than the source, so a reader checking 3.1–3.3 or 2.2 against Lemma 5.9–Theorem 5.18 finds a hypothesis missing. The statements are true as written: the routes work on the system for `(u, w)` and never differentiate `p` (2.4 differentiates `p r` only), and I found no step that needs `p′`. One sentence in Conventions 1 or 4 would settle it, for example: "Teschl assumes `p ∈ C¹` ((5.45), p. 153); the targets are stated for continuous `p`, and the routes are written for the system, which is why each is marked as proved here."

## N01 — Docstring numbers and the form of `Suggested.lean`

The docstrings number the Conventions one lower than the README from the second item on (`IsPruferAngle` says "1", README item 2; `nthLeast` and `RegularSLProblem` say "2", README item 3; `SLCoeffs.weight` says "3", README item 4). The module docstring would also say that the README is the roadmap and that all four headline theorems are statable at the pins, and the file would carry `/-! ## Layer k: … -/` comments in README order.

## N02 — In 2.3 the prime is both a name and a derivative

In 2.3 (lines 405–423) `u′` and `w′` name the eigenfunction for `Eₙ₊₁` and its quasi-derivative, while the route also writes "the derivatives `u′ / p`" and "differentiating `w′ = k w`". Another letter for the second eigenfunction (`(v, ω)`, as in the route of 2.1) would remove the ambiguity.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 Prüfer variables | `(sin x, cos x)`, `λ=1`; `θ_c=π` at `c=0`; trivial `(0,0)` | `θ′ = Im(z′ conj z)/ρ² = w²/(pρ²) − (q−λr)u²/ρ²`; at `θ=kπ`, `θ′=1/p>0`; `ρ cos π = −1 ≠ 1`; for `(0,0)` any continuous `θ` is an angle (elaborated) | true; nontriviality needed | none |
| 1.2 zero count | `θ=x` on `[0,2π]`, `[π/2,5π/2]`, `[0,π]`; `θ=x+2π` | `⌈2⌉−0−1=1`; `3−0−1=2`; `1−0−1=0`; `4−2−1=1`; lower bound `⌈θ(b)/π⌉ ≥ ⌊θ(a)/π⌋+1` from crossing | true | none |
| 1.3 angle comparison | `u=1`, `p₀=2`, `p₁=1`, `q=λ=0`; `sin x` vs `sin 2x`; `c=b` | `θ₀=θ₁=π/2`, `θ′=cos²/p=0`, `(1/p₁−1/p₀)cos²=0` with `p₁≠p₀`; `θ₁(π/2)=π>π/2`; both difference terms `≥0` | true; source's `p₁=p₀` false | none |
| 1.4 Sturm comparison | `sin x`/`cos 2x`; `cos x`/`cos 2x` on `[0,π/2]`; `p₁=4>p₀=1`; `u₀=0`; `u₁=0` | zero `π/4`; Wronskian `0` at `0`; `w₁′=−sin(x/2)=−u₁`, no zero, not a multiple; `u₀=0` makes conclusion fail; `(log ρ₁/ρ₀)′=((1/p₁−1/p₀)−Δ) sin θ cos θ` | true; `u₀` nontrivial needed, `u₁` not | none |
| 2.1 eigenvalue count | Dirichlet `[0,π]` at `λ=4`, `0`; Neumann `[0,π/2]` at `4`; Robin `α=π/4`, `β=π/2` at `1` | `⌈(2π−π)/π⌉=1`; `⌈(arctan π−π)/π⌉=0`; `⌈1⌉=1`; `θ(π)=5π/4`, `⌈3/4⌉=1`; `tan(πk)=1/k`: `k≈0.3834`, `1.2187`; none `≤0`; `t>−1` gives `⌈t⌉≥0` | true | none |
| 2.2 oscillation theorem | Dirichlet, Neumann, mixed (`α=π/2`, `β=π`) on `[0,π]` | `Eₙ=(n+1)²`, `n²`, `(n+½)²`; `⌈(β+nπ)/π⌉−0−1=n`; at `λ=4` zeros `π/4, 3π/4`, eigenvalues `1/4, 9/4` below | true | none |
| 2.3 interlacing | `sin 2x`/`sin 3x`, `sin 3x`/`sin 4x`, `n=0` | `π/3<π/2<2π/3`; `π/4<π/3<π/2<2π/3<3π/4`; one zero `π/2`; proportional case gives `k(Eₙ₊₁−Eₙ) r u=0`, so `k=0` | true | none |
| 2.4 Weyl asymptotics | `r=4`, `p=1` Dirichlet on `[0,1]`; Neumann `[0,π]` | `I=2`, `Eₙ−π²n²/4=π²(2n+1)/4`; `Eₙ=n²`, `I=π`, difference `0`; `h′/(2h)=(pr)′/(4pr)`; `|Θ−√μ I| ≤ α+π+A+B` | true; `O(n)` sharp | none |
| 3.1 Green function | Dirichlet `[0,1]`, `λ=0`; `λ=π²` | `W=(1−x)+x=1`; `∫G=x(1−x)/2`, `−f″=1`; `w_f′=(q−λr)f−rg` (term `−W g r/W`); at `π²` both `0` and `sin πx` solve `g=0` | true; hypothesis needed | none |
| 3.2 Hilbert basis | Dirichlet, Neumann on `[0,π]`; `r=4` on `[0,1]` | `√(2/π) sin((n+1)x)`; `B₀=1/√π`; `∫₀¹ 4 sin² = 2`, so `Bₙ=sin((n+1)πx)/√2` | true | none |
| 3.3 uniform convergence | `f=x(π−x)`; `f=1` with Dirichlet | `∫₀^π sin(kx) x(π−x)=2(1−(−1)^k)/k³`, series `∑ 8 sin(kx)/(πk³)`, odd `k`; partial sums `0` at `0`, `f(0)=1` | true; boundary conditions needed | none |
| `nthLeast`, `eigenvalue` | `{n²}`; SpecialFunctionsMathieu's definition | identical two-clause recursion on main (its `Suggested.lean`); `nthLeast S 0 = sInf S` by `rfl` | same object | none |
| `SLCoeffs.weight` | `r` arbitrary off `[a,b]` | `r` is a.e.-measurable for `volume.restrict (Icc a b)`; null sets equal Lebesgue's on `[a,b]` since `r>0` | intended measure | none |

- Source locators checked against the text: 29 into Teschl's author's version (printed page = file page − 11), all correct; 1 into his errata list (entry for p. 169), correct.
- Library declarations opened at the pin: 16 Mathlib (15 where cited; `ODE_solution_unique_of_mem_Icc_right` is in `Mathlib/Analysis/ODE/ExistUnique.lean`, C01), 3 Tau Ceti (`Analysis/ODE/Caratheodory.lean`, `Analysis/InnerProductSpace/Spectrum.lean`, `Analysis/PDE/Spectrum/Interval.lean`), hypotheses as the contracts state them.
- Cross-roadmap citations resolved on main: SpecialFunctionsMathieu Conventions and 3.1, SpecialFunctionsBessel 10.1 and its auxiliary contract, SpecialFunctionsLegendre 6.1, OperatorTheory/UnboundedOperators §4.8: 5 of 5 say what the README says.
- Automatic checks: all passed. Dependency check: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (11); each of the 11 theorems stays open under `simp`, `rfl` and `infer_instance`; signatures compared with the README by `#check`, no binder lost, no change.
- Downstream use: Sturm's oscillation theorem (Summary; special case SpecialFunctionsMathieu 3.1), 6 clauses: coefficients → Conventions 1; boundary angles → Conventions 3; enumeration → `nthLeast`; solutions with data at `a` → Tau Ceti Picard existence, Mathlib uniqueness; count → 2.1; zeros → 1.2.
- Downstream use: the expansion theorem (Summary), 5 clauses: `L²(r dx)` → Mathlib `Lp`, `SLCoeffs.weight`; compact symmetric resolvent → 3.1; eigenbasis → Tau Ceti spectral theorem; ordering and simplicity → 2.2; uniform convergence on the domain → 3.3.
- Overlap check: read WeylsLawForDirichletEigenvalues, TurningPointsAndUniformAiryExpansions, OscillationMatricesAndSmallVibrations, SpecialFunctionsMathieu, SpecialFunctionsLame, LyapunovStabilityOfODEs (and SpecialFunctionsBessel, SpecialFunctionsLegendre, SpecialFunctionsHeun, OperatorTheory/UnboundedOperators); the oscillation theorem for `p = r = 1` with Dirichlet or Neumann ends stays SpecialFunctionsMathieu 3.1's auxiliary target and the one-coefficient comparison stays SpecialFunctionsBessel 10.1's, each cited here as the special case; the general regular problem (two coefficients, weight, Robin ends, Weyl asymptotics, expansion) has no other owner.

Source independence: 17 passages compared with 2 sources (Teschl's book and its errata list), none shared; largest share Teschl's book, all 29 locators; contents compared with Teschl Chapter 5: independent (Layer 3 is §5.4 and comes last; Layers 1–2 split §5.5 with the comparison of Lemma 5.19 before the counting of Lemmas 5.15–5.16, which the *Needs:* line of 2.1 forces).

Research link: The targets are the oscillation, comparison and Weyl theorems of Teschl 2012, Ch. 5; SpecialFunctionsMathieu 3.1 (Levitan–Sargsjan) uses the case `p = r = 1`, and OperatorTheory/UnboundedOperators §4.8 (Teschl 2009; Eckhardt–Gesztesy–Nichols–Teschl) treats the singular expression. Rests on the README and those roadmaps on main.

## Not verifiable

- The *Prior formalization* paragraph: the files and declaration names credited to lean-DLMF, LeanPool, lean-CKMA and atlas-lean were not opened; the repositories are not among the texts this review reads.
- The published AMS edition of Teschl's book: only the author's preliminary version was read; the README cites that version and its printed pages.

## Source issues

- **Error** in Teschl, *Ordinary Differential Equations and Dynamical Systems* (author's version) at Lemma 5.19, last sentence, and the parenthesis of Theorem 5.20, p. 170: the source says equal Prüfer angles at `c` and `d` force `p₁ = p₀` on `(c, d)`; it should be `(1/p₁ − 1/p₀) cos² θ₀ = 0` there (`u = 1`, `q = λ = 0`, `p₀ = 2`, `p₁ = 1` has equal angles); affects a stated result.
- **Error** in the same source at the proof of Lemma 5.15, p. 169: the source says a comparison line starting at `π` is a supersolution, using `sin² ≥ sin² ε` along it and no weight `r`; it should be a line from `π − ε` to `ε` with `r` in the bound; affects the proof; corrected in print at the author's errata list, entry for p. 169.
- **Misprint** in the same source at the proof of Theorem 5.11, p. 161: the source says the kernel integral is at most `M(λ)²` times the norm of `1`; it should be `M(λ)²` times the square of that norm; affects nothing.
- **Misprint** in the same source at the proof of Lemma 5.24, p. 173: the source says the last term of the modified angle equation has coefficient `(pr)′/(pr)`; it should be `(pr)′/(4pr)`, by (5.106) with `h = √(λ r p)`; affects nothing.

## For the human reviewers

- **Scope.** All 29 source locators of the README are into one chapter of one textbook (Teschl 2012, Ch. 5, read in the author's version on his page); the layers reorder that chapter, and the description says the roadmap follows it.
- **Licence.** The README credits four public Lean repositories for special cases and the description says nothing is taken from them; `Suggested.lean` was not compared with those repositories (not read in this review).
