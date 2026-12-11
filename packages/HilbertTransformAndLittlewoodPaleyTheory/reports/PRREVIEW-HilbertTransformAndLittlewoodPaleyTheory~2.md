# Review of HilbertTransformAndLittlewoodPaleyTheory (pull request #5338 at c6dce62)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired. The quasicommutator estimate of §4.2 is now stated for bounded self-adjoint operators in the README and in `Suggested.lean`, and the added route from finite to general bounded spectra is sound: I recomputed its telescoping identity, its constant and each limit, and it keeps the Schatten-class input fixed, which is the point the direct reduction misses. There are five small corrections (two new, three carried over) and two format notes, none blocking. The questions for the human reviewers are unchanged: the main source, Volume I of *Analysis in Banach Spaces*, still could not be read.

## C01 — The description says the pull request depends on #4937, but UMDSpaces is now on main

A reader of the description would wait for a supplier that has already merged. The sentence "It depends on #4937 for the martingale inequalities on UMD spaces" was true when written; main now carries `TauCetiRoadmap/UMDSpaces/README.md` (added by the commit "Add roadmap for UMD spaces (#4937)"), with §§1.1–1.2, §2.1, §2.2 and §4.1 as this roadmap cites them. Text that would be right: "It uses the UMDSpaces roadmap for the martingale inequalities on UMD spaces." The description could also say in a clause that the operator-Lipschitz application is stated for bounded self-adjoint operators and uses the Borel calculus of VonNeumannAlgebras and the bounded spectral theorem of SelfAdjointSpectralTheory.

## C02 — The list of suppliers did not follow the change to §4.2

The *Needs* line of §4.2 (line 130) now cites VonNeumannAlgebras, V2.BorelCalculus, and SelfAdjointSpectralTheory §B.3, but "Results from other roadmaps and libraries" (lines 138–144) names neither, so a reader who uses that section as the list of suppliers misses two of them. In the same edit the *Needs* line lost its Mathlib item, while the route still ends with "Continuous functional calculus gives operator-norm convergence" and the Lean statement is written with Mathlib's `cfc`. One sentence in "From the UMD and Bochner roadmaps" (the two roadmaps supply the real spectral measure of a bounded self-adjoint operator, its Borel calculus with `‖π(f)‖ ≤ sup|f|`, and the representation `T = ∫ s dP`), and "Mathlib continuous functional calculus" restored to the *Needs* line, would close it.

## C03 — The symbols `βₓ⁺`, `βₓ⁻` mean unit-circle constants here and real-sign constants in the supplier cited for them (carried over)

Unchanged at this head. The Conventions (line 7) use Steinhaus variables for the one-sided constants over ℂ; UMDSpaces §1.2, now on main, defines `β⁺` and `β⁻` by Rademacher randomization and compares the real and complex constants only through the factor `π/2`. Nothing is false, since `finiteRandomNorm` is defined here. A sentence in §1.2 saying that the unit-circle constants are this roadmap's own and how they compare with the supplier's would let a reader match the two texts.

## C04 — Three theorems of `Suggested.lean` ask an implementer for nothing new (carried over)

Unchanged: `line_mihlin` (line 647) is `isotropic_mihlin` at `d = 1`, `finiteTransformNorm_lt_top_iff_hilbertBound` (line 160) repackages the theorem before it, and `hatExtension_latticePoint` (line 681) is the Check of §3.4. If they are kept as sanity checks, a word in their docstrings saying so is enough.

## C05 — About forty of the 104 theorems are steps of one proof route (carried over)

Unchanged: statements such as `gridOffset_represents`, `torusShear_measurePreserving` and `cube_face_integral` are lemmas inside the routes, so the file fixes the routes as well as the results. It would help to mark the headline statements, or to move the step statements into the README's prose.

## N01 — Lean file form (carried over)

The module docstring still does not say that the README is the roadmap and that this file states its headline theorems against the pins; roughly seventy declarations have no docstring.

## N02 — Library names without their namespace (carried over)

`rieszSymbol`, `rademacherMoment`, `MemWkp` and `schattenGauge` (line 144) are Tau Ceti declarations written without `TauCeti.`.

## Previous findings

- R01 — repaired: "Let `A` on `H` and `B` on `K` be bounded self-adjoint operators. For every bounded `V:K→H` with `X=AV−VB∈Sᵖ(K,H)`"; `quasicommutator_lipschitz` no longer carries `IsCompactOperator`; the route to general spectra is a paragraph of §4.2.

## Verified sound

| target | instances tried | values computed | result |
| --- | --- | --- | --- |
| 4.2 quasicommutator estimate, README and `quasicommutator_lipschitz` | `F(t) = t`; `F` constant; `V = 0`; `B = x` on `L²[0,1]`, `A = B +` rank one, `V = I` | `F = id`: both sides `‖X‖`, so `C ≥ 1` suffices. Constant: `L = 0`, left side 0, right side 0. `V = 0`: `0 ≤ 0`. Last pair: now in scope | holds; agrees with Potapov–Sukochev Theorem 1 |
| 4.2 telescoping of the polynomial divided difference | `q = s²`; `q = sⁿ` | `q = s²`: `AX + XB = A²V − VB²`. General: `Σ_{i+j=n−1} Aⁱ(AV−VB)Bʲ = AⁿV − VBⁿ` | holds |
| 4.2 uniform bound on the grid | common grid, extension of `q` by endpoint values | off-diagonal: Lipschitz constant of the extension is `sup_I|q′|`; diagonal: pinching weight `≤ sup_I|q′|`; total `(cₚ+1) sup_I|q′| ‖X‖` with `X` fixed | holds, constant independent of mesh |
| 4.2 limits | `‖A − Aₘ‖`; `Aₘⁱ X Bₘʲ`; Bernstein polynomials of `|x|` on `[−1,1]` | `‖A − Aₘ‖ ≤` mesh by `‖π(f)‖ ≤ sup|f|`; ideal inequality gives `Sᵖ` convergence; `(BₙF)′` is a convex combination of difference quotients, `≤ Lip(F)` | holds; lower semicontinuity is SchattenClassesAndSchurMultipliers §1.1 |
| `quasicommutator_lipschitz`, junk values | `‖X‖ = ∞` with `L = 0`; `p` | hypothesis excludes `‖X‖ = ∞`; without it `C·0·∞ = 0` and the left side is 0. `1 < p ≠ ∞` in the binders | no junk case makes it false |

The rows of the previous review, of `2b3ca2c`, stand for every untouched statement.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.2 | §§2.1–2.2, §3.3 (this roadmap) | yes | yes | unchanged |
| 4.2 | SchattenClassesAndSchurMultipliers §1.1, §§3.3–3.4, §4.1 | yes, main | yes | §1.1 gives lower semicontinuity of the gauge for the operator norm, used by the new route |
| 4.2 | OperatorsOnBochnerSpaces §3.2 | yes, main | yes | unchanged |
| 4.2 | NoncommutativeIntegration §1.5, §2.5, §8.3 | yes, main | yes | unchanged |
| 4.2 | VonNeumannAlgebras, V2.BorelCalculus | yes, main | yes | spectral measure, multiplicative Borel calculus, `‖π(f)‖ ≤ sup|f|` |
| 4.2 | SelfAdjointSpectralTheory §B.3 (SA-B31, SA-B35) | yes, main; the anchor resolves | yes | real spectral measure of a bounded self-adjoint operator; `T = ∫ s dP` |

- Source locators checked against the text: 2 (Potapov–Sukochev Theorem 1, potapov-sukochev-2011 line 76, self-adjoint and possibly unbounded with difference in the Schatten class; Theorem 7, line 339, boundedness of the divided-difference double operator integral). The locator into Volume I in the changed paragraph (§§5.4 and 5.7, pp. 421–429, 463) could not be opened.
- Library declarations opened at the pins: `TauCeti.schattenGauge` (Analysis/OperatorIdeal/Family/Schatten/Scale.lean; at finite `p` the gauge of the Schatten family, so a finite value is membership); Mathlib `cfc` through the imports of ContinuousFunctionalCalculus.Basic and CStarAlgebra.ContinuousLinearMap.
- Cross-roadmap citations resolved: 5 rows above, all on main; UMDSpaces is on main with the sections cited elsewhere in the README.
- Dependency check: `depcheck: 28 roadmaps, 126 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates at the pins; 98 warnings, all `declaration uses sorry`; no `set_option`, no sorried definition. One-tactic probe of `quasicommutator_lipschitz` on a copy (`simp`, `rfl`, `infer_instance`): not closed. `#check @quasicommutator_lipschitz`: the elaborated type has both completeness instances and the two `IsSelfAdjoint` hypotheses and agrees with the README sentence.
- Automatic checks: all passed at this head; nothing changes outside the roadmap folder.
- Overlap check: read UMDSpaces, SchattenClassesAndSchurMultipliers, BanachValuedMartingales; operator-Lipschitz and quasicommutator estimates: SchattenClassesAndSchurMultipliers leaves Potapov–Sukochev Theorems 1 and 7 to a later roadmap, this one owns the bounded case; spectral measures: VonNeumannAlgebras and SelfAdjointSpectralTheory own them, cited here. No other open pull request changes this roadmap.

Source independence: changed passages only; 3 passages (the statement, the sentence on its special cases, the route to general spectra) compared with 1 source (Potapov–Sukochev, Theorem 1, Theorem 7 and the proof of Theorem 1), none shared: the roadmap's route by polynomials and Bernstein approximation is not the source's. Largest share Volume I, Chapter 5, 20 of 25 locators, text and table of contents not readable; no layer was added, removed or reordered.

Research link: The headline targets are the Burkholder–Bourgain characterisation of UMD spaces by the Hilbert transform and the Littlewood–Paley and Mihlin theory on UMD spaces as presented by Hytönen, van Neerven, Veraar and Weis (2016), and they are used for the operator-Lipschitz theorem of Potapov and Sukochev (2011); README references, and the second source as read.

## Not verifiable

- "These specialize to the two compact cases in the chapter" and the locator §§5.4 and 5.7, pp. 421–429, 463 of Volume I in the changed paragraph: the chapter is behind the publisher's paywall.
- Every other locator into Volumes I, II and III and the two errata locators: as in the previous review.

## Source issues

- none

## For the human reviewers

- **Not tested.** Volume I, Chapter 5 carries 20 of the README's 25 source locators; neither its text nor its table of contents could be read, so wording and arrangement were not compared with it (arrangement only through the README's own locators).
- **Scope.** The pull request's description says the authors plan to formalize all three volumes of the book and that this roadmap covers Chapter 5 of Volume I; the references list that book and one research article.
- **Licence.** `Suggested.lean` opens with "Copyright (c) 2026 Emiel Lorist … Apache 2.0", and the README (line 144) links a public Lean development by Lorist and van Neerven on the same subject; I did not compare the declarations with that repository.
