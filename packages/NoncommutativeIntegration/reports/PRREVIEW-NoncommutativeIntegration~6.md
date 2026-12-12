# Review of NoncommutativeIntegration (pull request #5506 at 7886790)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 92 changed lines since `93b9101`. The new §2.7 (strip Poisson kernel, the Banach-valued Poisson formula, the logarithmic and `L^q` boundary estimates), its seven Lean declarations and the added reference line were checked by computation and against Bergh–Löfström §4.3; every statement is true as written and the file elaborates, so the folder is accepted. There are two small corrections and three format notes, none blocking. One point is left to the human reviewers: the cited pages of *Analysis in Banach Spaces* could not be read.

## C01 — The route of the logarithmic estimate links to an open Tau Ceti pull request as if the majorant bound were available

A reader of §2.7 who follows the link after "the majorants can be taken constant on arcs of arbitrarily small measure" (`README.md` line 553) lands on a pull request of the library that is not merged: the pinned Tau Ceti has no harmonic-majorant statement for the complex method (its `Analysis/Normed/Interpolation/ComplexMethod/` has no such file, and no declaration there mentions a majorant), and the `*Needs:*` line does not list the step. An implementer cannot tell whether the step is an input or part of this target, and a pull-request link goes stale when it merges.

The step is short and belongs to this section: for a bounded holomorphic Φ on the strip whose real part on the two lines dominates `log bⱼ`, the function `exp(−Φ)·f` has boundary norms at most 1, so the trace bound of §2.3 gives `‖f(θ)‖_θ ≤ exp(Re Φ(θ))`. Replace the link by a sentence saying that the majorant bound is proved here from §2.3 in this way (that is the whole proof of Bergh–Löfström, Lemma 4.3.2).

## C02 — "Admissible bounded-boundary function" is defined nowhere in the README

In the second paragraph of §2.7 (line 543) the class of functions the two estimates are about is named by a term the README does not define; §2.3 speaks of "the nonvanishing boundary formulation". The estimates are true for that class (multiply by `exp(δ(z²−θ²))` and let δ→0), but a reader has to guess that this is what is meant, and that the vanishing class of §2.3 is included. The term is the docstring wording of `TauCeti.CompatibleCouple.IsBoundedStripFunction` (`TauCeti/Analysis/Normed/Interpolation/ComplexMethod/Basic.lean`), against which the Lean statements are written.

Say "a function of the nonvanishing boundary formulation of §2.3 (bounded continuous boundary traces in `E₀` and `E₁`; Tau Ceti's `IsBoundedStripFunction`)", and add that Tau Ceti module to the `*Needs:*` line, since the two estimates in `Suggested.lean` use its `ComplexMethodSpace` and `toSum`.

## N01 — Three new theorems have no docstring and no new declaration is tied to §2.7

`stripPoissonKernel_pos`, `integral_stripPoissonKernel` and `memLp_stripPoissonKernel` (`Suggested.lean` lines 130–137) carry no docstring, none of the seven new docstrings says "README §2.7" as the older ones name their sections, and the README does not name the seven declarations. One line each would let a reader match prose and Lean.

## N02 — §2.7 has no locator at its claims

The only locator is in the References entry. Bergh–Löfström, §4.3, p. 93, a book the README already cites, gives the kernels for both lines, the masses `1−θ` and `θ`, and Lemma 4.3.2 (i)–(iii), which are the logarithmic estimate, the Jensen form and the sum form of §2.7; it could stand in parentheses at those sentences beside the Hytönen–van Neerven–Veraar–Weis lemmas.

## N03 — The `*Needs:*` line of §2.7 names Mathlib inputs in words

"Mathlib disc Poisson formula, Bochner integration, Jensen and Hölder" (line 560) could name the declarations, as §2.3 does: `DiffContOnCl.circleAverage_poissonKernel_smul` (`Mathlib/Analysis/Complex/Poisson.lean`), `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`, `Real.geom_mean_le_arith_mean2_weighted`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.7 kernel `P(u,t)`; `stripPoissonKernel` | Bergh–Löfström p. 93 formula for j=0 and j=1; u=1/2 | j=0 simplifies to `sin πu/(2(cosh πt−cos πu))`; j=1 to `P(1−u,t)`; `P(1/2,t)=1/(2cosh πt)` | agrees | none |
| positivity; `stripPoissonKernel_pos` | 0<u<1, any t | `sin πu>0`; `cosh πt≥1>cos πu`; fails only at u∈{0,1}, excluded by `hu` | true | none |
| masses; `integral_stripPoissonKernel` | `∫dx/(cosh x−cos a)=2(π−a)/sin a`, a=πu | left line `(sin πu/2)(1/π)(2π(1−u)/sin πu)=1−u`; right `u`; sum 1 | true | none |
| `Lʳ` membership; `memLp_stripPoissonKernel` | r=1, r=∞ | r=1 norm `1−u`; r=∞ norm `P(u,0)=cot(πu/2)/2`, e.g. 1/2 at u=1/2; exponential decay | true | none |
| Poisson formula; `eq_stripPoisson_integrals` | f=1; `f=a^z` at z=θ | f=1: `(1−u)+u=1`. `a^z`, L=log a: `sinh((1−θ)L)/sinh L + e^L sinh(θL)/sinh L = e^(θL)` | true | none |
| logarithmic estimate; `norm_le_exp_stripPoisson` | `f=a^z` on (ℂ,ℂ); ε→0; b₀≡0 on a set | left `θ log a`; right `0·(1−θ)+θ log a`; ε form bounded integrand `log ε ≤ · ≤ log(M+ε)`; infimum over ε gives extended-log form | true, equality case | none |
| Jensen form | weights `w₀=1−θ`, `w₁=θ` | `Kⱼ/wⱼ` has mass 1; `∫Kⱼ log bⱼ ≤ wⱼ log(∫Kⱼbⱼ/wⱼ)`; `a^z`: `1^(1−θ)·a^θ` | true | none |
| `L^q` bound; `norm_le_stripPoisson_lp` | q₀=q₁=∞ on `a^z`; q₀=1 | `(A₀/w₀)^w₀(A₁/w₁)^w₁ ≤ A₀+A₁`; `(1−θ)+θa ≥ a^θ`; q₀=1 needs `hg₀`, present (else `lpNorm`=0) | true | none |
| existence clause of `norm_le_stripPoisson_lp` | θ∈(0,1) | `F θ` lies in the image of `toSum` by `norm_le_of_isBoundedStripFunction`'s Gaussian regularisation; `toSum_injective` | true | none |
| Check of §2.7 | a>1, θ | boundary norms 1 and a; both sides `θ log a`; with the masses exchanged the right side would be `(1−θ) log a` | true, tests the kernel assignment | none |
| §2.3 (cited by §2.7) | nonvanishing formulation | pinned `IsBoundedStripFunction` has bounded continuous traces; `norm_le_of_isBoundedStripFunction` gives `‖u‖≤‖g‖` | covers the use | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.7 | no other roadmap (its own §2.3; Mathlib) | — | — | no cross-roadmap citation in the changed text |

- Downstream use: OperatorsOnBochnerSpaces §7.3 (the boundary `Lᵖ` estimate for Calderón evaluation), 3 clauses: bounded-boundary strip function → §2.3 and `IsBoundedStripFunction`; boundary norms in `L^(qⱼ)` → §2.7 hypothesis; bound by `‖Kⱼ‖_(qⱼ′)‖bⱼ‖_(qⱼ)` → §2.7, `norm_le_stripPoisson_lp`.
- Source locators checked against the text: 3 in Bergh–Löfström (kernel formula and Lemma 4.3.2 at `031ce955…` lines 2835–2843, masses at line 2861, Theorem 4.3.1 at line 2826; printed p. 93). The seeded sample has no target inside the changed text; §2.3 was read as the section §2.7 rests on.
- Library declarations opened at the pin: `TauCeti.CompatibleCouple.IsBoundedStripFunction`, `ComplexMethodSpace.toSum`, `toSum_injective`, `norm_le_of_isBoundedStripFunction` (`TauCeti/Analysis/Normed/Interpolation/ComplexMethod/Basic.lean`); `MeasureTheory.lpNorm` (`Mathlib/MeasureTheory/Function/LpSeminorm/Defs.lean`); `DiffContOnCl.circleAverage_poissonKernel_smul` (`Mathlib/Analysis/Complex/Poisson.lean`); `TauCeti.planarPoissonIntegral` (disc only).
- Duplication by object: no strip Poisson kernel or strip boundary estimate in the pinned Mathlib or Tau Ceti; the library pull request linked from §2.7 is open and touches no file at the pin. On main only ExplicitZetaBounds §3.5 uses the harmonic measure of the strip, at the midline, for a scalar Poisson–Jensen inequality with a growth hypothesis: a different statement, and its density `1/(2cosh π(y−t))` equals `P(1/2,·)`.
- Record: 92 insertions, 0 deletions; no layer or item removed or renumbered; §2.7 follows §2.6 at the end of Layer 2 before Examples; no old line changed.
- Elaboration: `lake env lean` on `Suggested.lean` gives `sorry` warnings only; the seven elaborated types were compared with §2.7 (no lost binder). One-tactic probe (`simp [stripPoissonKernel]`, `unfold; positivity`) closes none of the three kernel theorems.
- Dependency check output: `depcheck: 36 roadmaps, 149 edges, 0 problem(s)`. Automatic checks: all passed.
- Other open pull requests: the two tree-wide revisions that touch this README conflict with `main` itself in this file, so no order is owed by this change. The description and title agree with the head.

Overlap check: read SchattenClassesAndSchurMultipliers, TracesOnCStarAlgebras, VonNeumannAlgebras; nothing shared with the changed text (all three cite this roadmap's §§1.4–2.6 and state no strip kernel or boundary estimate).

Source independence: changed passages only; 5 passages compared with 1 source (Bergh–Löfström §4.3), none shared; largest share Hytönen–van Neerven–Veraar–Weis, 1 of 1 locators in the changed text, whose text could not be read; contents not compared (no layer added, removed or reordered).

Research link: Layers 5–8 state the noncommutative Khintchine (Lust-Piquard 1986, Lust-Piquard–Pisier 1991), Ball–Carlen–Lieb (1994) and Burkholder–Gundy (Pisier–Xu 1997) inequalities in Haagerup's Lp spaces; §2.7 is the Calderón boundary estimate used for Peetre's comparison of real and complex interpolation. Rests on the README's summary and sources.

## Not verifiable

- Hytönen–van Neerven–Veraar–Weis, *Analysis in Banach Spaces* I, Lemmas C.2.9–C.2.10, Corollary C.2.11, pp. 544–545 (the added reference line): the publisher's copy is paywalled, its contents page is behind a login, and no copy is in the sources cache. The statements themselves were verified against Bergh–Löfström §4.3 and by computation.

## Source issues

- none

## For the human reviewers

- **Not tested.** The only source the changed text cites, *Analysis in Banach Spaces* Volume I (Appendix C.2, pp. 544–545), could not be read: its locators and its wording were not compared with §2.7 (`README.md` lines 531–563, 1561–1563).
