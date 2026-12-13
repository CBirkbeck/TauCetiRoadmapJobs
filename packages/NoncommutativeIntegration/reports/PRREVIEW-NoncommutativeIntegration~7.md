# Review of NoncommutativeIntegration (pull request #5663 at e63a8a6)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 77 changed lines since `fcc6408`. The rewritten §2.7 (the class of strip functions, the majorant route through §2.3, the Jensen, AM–GM and Hölder steps, the new locators and the named library inputs), the reference line and the docstrings of `Suggested.lean` were checked by computation, against Bergh–Löfström §4.3 and against the pinned libraries; every changed statement is true as written, the file elaborates, and all five remarks of the previous review are repaired, so the folder is accepted. There are one small correction (in untouched text) and one format note, neither blocking. One point is left to the human reviewers: the cited pages of *Analysis in Banach Spaces* could not be read.

## C01 — Untouched text: `README.md`, "From Mathlib" contracts (line 1518), names an instance the pinned Mathlib does not have

The supplier list cites `CStarAlgebra.instNonnegSpectrumClass'`, and a reader who looks it up finds nothing: `#check @CStarAlgebra.instNonnegSpectrumClass'` against the pinned Mathlib answers "Unknown constant". The instances of that class the pin declares for C*-algebras are `CStarAlgebra.instNonnegSpectrumClassComplexUnital` (`Mathlib/Analysis/CStarAlgebra/ContinuousFunctionalCalculus/Basic.lean`) and `instNonnegSpectrumClassComplexNonUnital` (`Mathlib/Analysis/CStarAlgebra/ContinuousFunctionalCalculus/Order.lean`), with `NonnegSpectrumClass.of_starOrderedRing` for the real scalars. This pull request did not write the line (it is on `main`); a separate change could name the class `NonnegSpectrumClass` or one of these instances.

## N01 — §2.3 and §2.7 name the same class of strip functions differently

§2.7 (line 545) calls it "the bounded-boundary formulation of §2.3", while §2.3 calls it "the nonvanishing boundary formulation". §2.7 now says what it means, so nothing is unclear; one name in both places would let a reader match them at once.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.7 kernel `P(u,t)`, `stripPoissonKernel` (seeded sample) | Bergh–Löfström p. 93 formula, j=0 and j=1; u=1/2 | j=0: `e^(−x) sin πs/(1−2e^(−x)cos πs+e^(−2x)) = sin πs/(2(cosh x−cos πs))`; j=1 gives `P(1−s,·)`; `P(1/2,t)=1/(2cosh πt)` | agrees | none |
| positivity, masses, `Lʳ` membership | 0<u<1; r=1, ∞ | `sin πu>0`, `cosh πt≥1>cos πu`; masses `1−u`, `u` (sum 1; Bergh–Löfström p. 94 states the same); sup `cot(πu/2)/2` | true | none |
| Poisson formula, `eq_stripPoisson_integrals` | f=1; `f=a^z` at θ | f=1: `(1−u)+u=1`; `a^z`: `sinh((1−θ)L)/sinh L + e^L sinh(θL)/sinh L = e^(θL)` | true | none |
| class of functions (changed sentence) | traces vanishing at infinity; constant function | pinned `IsBoundedStripFunction`: `DiffContOnCl` on the strip, bounded, traces in `ℝ →ᵇ Xⱼ`; vanishing traces are bounded continuous, so included | matches the Lean hypothesis | none |
| majorant route (changed) | `exp(−Φ)f` with `Re Φ=φ≥log(bⱼ+ε)` on the lines | boundary norms `≤ exp(−φ)(bⱼ)<1`; Φ bounded and continuous on the closed strip, so the product is in the class; trace bound gives `‖f(θ)‖≤|exp Φ(θ)|=exp(Re Φ(θ))`; centre value = circle average | true; same step as Bergh–Löfström p. 94 | none |
| logarithmic estimate, `norm_le_exp_stripPoisson` | `f=a^z` on (ℂ,ℂ); ε↓0 | left `θ log a`; right `(1−θ)·0+θ log a`; integrand between `log ε` and `log(M+ε)`, monotone limit gives the extended-log form | true, equality case | none |
| Jensen form (changed wording) | weights `1−θ`, `θ`; `a^z` | `Kⱼ/wⱼ` has mass 1; `∫Kⱼ log bⱼ ≤ wⱼ log(∫Kⱼbⱼ/wⱼ)`; `a^z`: `1^(1−θ)·a^θ` | true | none |
| AM–GM step (new sentence) | `Aⱼ=∫Kⱼbⱼ` | `(A₀/w₀)^w₀(A₁/w₁)^w₁ ≤ w₀·A₀/w₀+w₁·A₁/w₁ = A₀+A₁`; `a^z`: `a^θ ≤ (1−θ)+θa` | true | none |
| `L^q` bound, `norm_le_stripPoisson_lp` | q₀=q₁=∞; q₀=1, r₀=∞ | `∫Kⱼbⱼ ≤ ‖Kⱼ‖_(rⱼ)‖bⱼ‖_(qⱼ)`; at ∞: `(1−θ)·1+θ·a ≥ a^θ`; finite pair by the real Hölder lemma, endpoints by the `eLpNorm` lemma | true | none |
| Check of §2.7 | a>1 | boundary norms 1 and a; both sides `θ log a`; exchanged masses would give `(1−θ) log a` | true, tests the kernel assignment | none |
| §2.3 (cited by §2.7) | nonvanishing formulation | pinned `norm_le_of_isBoundedStripFunction`: for θ∈[0,1], `toSum u = F θ` gives `‖u‖≤‖g‖` | covers the use | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.7 | no other roadmap (its own §2.3; Tau Ceti and Mathlib declarations) | — | — | no cross-roadmap citation in the changed text |

- Downstream use: OperatorsOnBochnerSpaces §7.3 (boundary `Lᵖ` estimate for Calderón evaluation), 3 clauses: bounded-boundary strip function → §2.3 and `IsBoundedStripFunction`; boundary norms in `L^(qⱼ)` → §2.7 hypothesis; bound by `‖Kⱼ‖_(qⱼ′)‖bⱼ‖_(qⱼ)` → §2.7, `norm_le_stripPoisson_lp`. Its link to the §2.7 heading still resolves (heading unchanged).
- Previous review (no findings): C01 repaired (the pull-request link is gone; "The endpoint norms of `exp(−Φ)f` are at most 1, so §2.3 gives…"); C02 repaired ("whose traces on `Re z=j` are bounded and continuous in the norm of `Eⱼ`", the module in `*Needs:*`); N01 repaired (docstrings on all three, "README §2.7" on all seven, names in the README); N02 repaired (locators at each claim); N03 repaired (declarations named).
- Source locators checked against the text: 4 in Bergh–Löfström (`031ce955…` lines 2835–2843: kernels and Lemma 4.3.2 (i)–(iii) on printed p. 93; lines 2850–2863: proof and the masses on printed p. 94). Of the seeded sample only §2.7 lies in the changed text.
- Library declarations opened at the pin: `TauCeti.CompatibleCouple.IsBoundedStripFunction` and `ComplexMethodSpace.norm_le_of_isBoundedStripFunction` (`TauCeti/Analysis/Normed/Interpolation/ComplexMethod/Basic.lean`); `DiffContOnCl.circleAverage_poissonKernel_smul` (`Mathlib/Analysis/Complex/Poisson.lean`); `ConcaveOn.le_map_integral` (`Mathlib/Analysis/Convex/Integral.lean`); `Real.geom_mean_le_arith_mean2_weighted` (`Mathlib/Analysis/MeanInequalities.lean`); `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg` (`Mathlib/MeasureTheory/Integral/Bochner/Basic.lean`); `MeasureTheory.eLpNorm_smul_le_mul_eLpNorm` (`Mathlib/MeasureTheory/Function/LpSeminorm/CompareExp.lean`). All exist.
- Duplication by object: no strip Poisson kernel or majorant statement in the pinned Mathlib or Tau Ceti; among open and merged roadmaps only this folder states one.
- Record: no heading, layer, item or Lean declaration removed, added or restated; the Lean diff is docstrings only.
- Elaboration: `lake env lean` on `Suggested.lean` gives 11 `sorry` warnings and nothing else. One-tactic probe (`unfold; positivity`, `simp [stripPoissonKernel]`) closes none of the four kernel and Poisson-formula theorems.
- Dependency check output: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`. Automatic checks: all passed. No change outside the pull request's two folders. The other open pull request that edits this folder merges cleanly with this one. Title and description agree with the head.

Overlap check: read SchattenClassesAndSchurMultipliers, TracesOnCStarAlgebras, VonNeumannAlgebras; nothing shared with the changed text (none states a strip kernel or a boundary estimate).

Source independence: changed passages only; 5 passages compared with 1 source (Bergh–Löfström §4.3), none shared (the majorant route uses the same idea in other words); largest share Bergh–Löfström, 4 of 7 locators in the changed text; the other 3 are in Hytönen–van Neerven–Veraar–Weis, whose text could not be read; contents not compared (no layer added, removed or reordered).

Research link: Layers 5–8 state the noncommutative Khintchine (Lust-Piquard 1986, Lust-Piquard–Pisier 1991), Ball–Carlen–Lieb (1994) and Burkholder–Gundy (Pisier–Xu 1997) inequalities in Haagerup's Lp spaces; §2.7 is Calderón's boundary estimate, used for Peetre's comparison of real and complex interpolation. Rests on the README's summary and sources.

## Not verifiable

- Hytönen–van Neerven–Veraar–Weis, *Analysis in Banach Spaces* I, Lemmas C.2.9 and C.2.10 and Corollary C.2.11, pp. 544–545 (three locators in §2.7 and the reference line): the publisher's copy is paywalled and no legal copy is in the sources cache. The statements themselves were verified by computation and against Bergh–Löfström §4.3.

## Source issues

- none

## For the human reviewers

- **Not tested.** *Analysis in Banach Spaces* Volume I, Appendix C.2 (pp. 544–545) could not be read: its three locators and its wording were not compared with §2.7 (`README.md` lines 540, 560, 568). The description says the authors checked them against the printed pages.
