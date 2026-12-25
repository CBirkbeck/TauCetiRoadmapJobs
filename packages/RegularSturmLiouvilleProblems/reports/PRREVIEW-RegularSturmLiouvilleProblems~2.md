# Review of RegularSturmLiouvilleProblems (pull request #3530 at cc79979)
**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 88 lines changed since `b4a17f3`: the new credits to MathGenome and PaperLib were read against those repositories at the commits the description names and say what the files state, the renamed Tau Ceti existence theorem and its contract agree with the pin, and `core = true` is right for a `math.CA` roadmap in analysis. No statement changed. There are three small corrections (two carried from the previous review, one new) and two format notes, none blocking; two points are left for the human reviewers.

## C01 — The uniqueness lemma is still cited in the wrong Mathlib file

In the supplier contracts (From Mathlib, line 767), `ODE_solution_unique_of_mem_Icc_right` is placed in `Mathlib/Analysis/ODE/Gronwall.lean`. At the pin it is declared in `Mathlib/Analysis/ODE/ExistUnique.lean`, so an implementer who opens the cited file does not find it; the "(same file)" of the next bullet, for `norm_le_gronwallBound_of_norm_deriv_right_le`, is right only for the file name as printed. Give `ExistUnique.lean` for the first bullet and `Gronwall.lean` by name for the second.

## C02 — The README still does not say that the source assumes `p ∈ C¹` and the targets do not

Teschl's standing assumption (5.45), p. 153, has `p` continuously differentiable and his domain (5.54) is `C²`; every target here has `p` only continuous. The new *Prior formalization* paragraph now says the quasi-derivative setting is new relative to the Lean developments, but a reader checking 2.2 or 3.1–3.3 against Lemma 5.9–Theorem 5.18 still finds a hypothesis missing with no explanation. One sentence in Conventions 1 or 4 would settle it, for example: "Teschl assumes `p ∈ C¹` ((5.45), p. 153); the targets are stated for continuous `p`, and the routes are written for the system."

## C03 — The prior-work line of 1.1 credits MathGenome with the crossing property in a form its statement file does not have

In 1.1 (line 93) "Prüfer angles with this equation and the crossing property are in MathGenome". The crossing property of 1.1 is global: `θ(x) ≥ k π` gives `θ(y) > k π` for `y ∈ (x, b]`. MathGenome's statement for its Prüfer file (`UpwardCrossings` in `Specs/D13Unified/Ch10/Prufer.lean`) is the local fact that the angle has derivative `1/p > 0` at each zero of the solution; the global form is PaperLib's (`weightedSLPruferPhase_gt_of_eq_int_mul_pi`). The Scope paragraph already words it correctly ("upward crossings"). In 1.1, "and upward crossings at the zeros" for MathGenome would match it.

## N01 — Docstring numbers and the form of `Suggested.lean`

Unchanged from the previous review: the docstrings number the Conventions one lower than the README from the second item on (`IsPruferAngle` says "1", `nthLeast` and `RegularSLProblem` say "2", `SLCoeffs.weight` says "3"); the module docstring would say that the README is the roadmap and that all four headline theorems are statable at the pins, and the file would carry `/-! ## Layer k: … -/` comments.

## N02 — In 2.3 the prime is both a name and a derivative

Unchanged: `u′`, `w′` name the eigenfunction for `Eₙ₊₁` while the route also writes derivatives with a prime. Another letter (`(v, ω)`, as in 2.1) would remove the ambiguity. In 3.1, "for `u_b` on the reflected interval" is no longer needed, since the cited existence theorem takes any `t₀ ∈ [a, b]`; it remains true.

## Previous findings

The previous report had no finding. Its small corrections and format notes at this head:

- C01 — not repaired: line 767 still reads `ODE_solution_unique_of_mem_Icc_right` (`Mathlib/Analysis/ODE/Gronwall.lean`); written again as C01.
- C02 — not repaired: no sentence on Teschl's `p ∈ C¹`; written again as C02.
- N01 — not repaired: `Suggested.lean` is unchanged; written again as N01.
- N02 — not repaired: 2.3 is unchanged; written again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Scope, PaperLib bullet: the substitution `t = ∫ₐˣ 1/p` | general `p > 0`; `p = 4`, `q = 0`, `r = 1`, `u = sin(x/2)` | `du/dt = p u′ = w`; `dw/dt = p w′ = p(q − λ r) u`, so `−ü + (p q) u = λ (p r) u`; instance: `t = x/4`, `u = sin 2t`, `ü = −4u = −λ p r u` with `λ = 1` | true; `p q`, `p r` continuous, `p r ≥ c > 0` on `[a, b]` | none |
| Scope, MathGenome bullet: "1.3 at `b`, in strict form" | one equation, `λ₀ < λ₁`, `θ₀(a) = θ₁(a) = 0` | equality at `b` forces `(λ₁ − λ₀) r sin² θ₀ = 0` on `[a, b]` (1.3, third part), so `θ₀ ≡ k π`, against `θ′ = 1/p > 0` there | strictness follows from 1.3 as stated | none |
| 2.1, existence of `(u_μ, w_μ)` by the Tau Ceti theorem | `t₀ = a`, `F = 0`, `M` continuous on `[a, b]` | hypotheses at the pin: `t₀ ∈ Icc a b`, `IntegrableOn M`, `IntegrableOn F`; conclusion `x t = ODE.picard … t₀ x₀ x t` on `[a, b]`; continuous `M` is integrable on a compact interval | contract as the README now states it | none |
| 2.2 prior-work line: "first four items" for MathGenome | items 1–4 against its statements | strictly increasing, tends to `∞`, exhaustive (`IsDirichletSequence`); `ncard = j − 1` for the `j`-th (`OscillationCount`); `finrank = 1` (`Expansion`); "exactly `n` below `Eₙ`" follows from the first two | as credited, Dirichlet ends, `p ∈ C¹` | none |

The rows for the statements the change does not touch stand as in the previous review, of `b4a17f3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.3, 2.1, 2.2, 3.1, 3.2 (changed) | no other roadmap on a *Needs:* line | — | — | 2.1 cites Tau Ceti and Mathlib only, checked at the pins |

- Source locators checked: none added or changed by the diff; the 30 of the previous review stand.
- Library declarations opened at the pin: `TauCeti.exists_continuousOn_forall_mem_Icc_eq_picard` (`TauCeti/Analysis/ODE/Caratheodory.lean`), hypotheses and conclusion as the contract states; the earlier name occurs nowhere in the folder; `ODE_solution_unique_of_mem_Icc_right` is in `Mathlib/Analysis/ODE/ExistUnique.lean` (C01).
- Credited files read (statements, not proofs) at the description's commits: MathGenome `Ch10` `Prufer`, `Oscillation`, `Comparison`, `GreenOperator`, `Spectrum` and their `Specs` files (no `sorry` in the proof files; `comparison`, `oscillation_count`, `spectrum` exist); PaperLib `SeparatedBoundary`, `SeparatedPruferSpectral`, `SeparatedSpectrum`, `Spectral`, `SturmLiouville/Basic` (the three named declarations and `tendsto_eigval_atTop` exist, hypotheses as credited; no limit of `slSeparatedEigenvalue` in `n` is stated).
- Cross-roadmap citations: none added or changed.
- Automatic checks: all passed. Dependency check: `depcheck: 137 roadmaps, 667 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. No fingerprint changes. Nothing changed outside the folder.
- Elaboration: `Suggested.lean` (unchanged since `b4a17f3`) elaborates at this head with `sorry` as the only warning (11).
- `metadata.toml`: `topic = "math.CA"`, `core = true`; analysis, so the key is right.
- Filed text: none found.
- Overlap check: read SpecialFunctionsMathieu, SpecialFunctionsSpheroidal, SpecialFunctionsLame, WeylsLawForDirichletEigenvalues, PeriodicOrbitsAndThePoincareMap (the lists are those of the previous review plus the last); nothing shared beyond the special cases already cited (SpecialFunctionsMathieu 3.1), and the diff adds no object.

Source independence: changed passages only: 9 passages compared with 2 public Lean repositories (10 files of MathGenome, 5 of PaperLib), none shared (the credits describe statements in the README's own notation); largest share Teschl's book, all 29 locators, unchanged; contents not compared again (no layer added, removed or reordered).

Research link: The targets are the oscillation, comparison and Weyl theorems of Teschl 2012, Ch. 5; SpecialFunctionsMathieu 3.1 (Levitan–Sargsjan) uses the case `p = r = 1`, and OperatorTheory/UnboundedOperators §4.8 (Teschl 2009; Eckhardt–Gesztesy–Nichols–Teschl) treats the singular expression. Rests on the README and those roadmaps on main.

Scope: mainstream mathematics — classical analysis (ordinary differential equations, spectral theory); every headline is in G. Teschl, *Ordinary Differential Equations and Dynamical Systems*, Graduate Studies in Mathematics 140, American Mathematical Society, 2012 (venue verified in the DOI registry record of 10.1090/gsm/140); no cited source is the pull request author's; lowest rung is Tau Ceti's linear ODE existence.

## Filed text

Filed text: none found.

## Not verifiable

- The proofs in MathGenome and PaperLib were not built: the credits were compared with the statements and declaration names in the files, not with a compiled development.
- The negative claims of the *Prior formalization* paragraph ("none of those read has …") hold for the files read here (for PaperLib's `SturmLiouvilleNodal`, the four files above); the rest of the two repositories, and the four repositories credited at the previous head, were not searched.
- The published AMS edition of Teschl's book: only its registry record was read this round; the locators were checked in the previous review against the author's version, which the README cites.

## Source issues

- none (no source locator was added or changed; the four issues recorded by the previous review, of `b4a17f3`, stand)

## For the human reviewers

- **Single source.** All 29 source locators of the README are into one chapter of one textbook (Teschl 2012, Ch. 5); the layers reorder that chapter, and the pull request's description says the roadmap follows it.
- **Licence.** The README now credits six public Lean repositories and the description says nothing is taken from them. For MathGenome and PaperLib (both Apache-2.0) the files read share no declaration name or statement with `Suggested.lean`; the other four were not compared.
