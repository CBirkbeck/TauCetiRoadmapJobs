# Review of MarkovProcesses (pull request #6683 at 09cbac8)
**Verdict:** accepted

**Summary.** Accepted: no finding. The comparison paragraph of §12.1 now describes Doeblin's bound and the drift theorem of FiniteGibbsPointProcesses §§7.2–7.3 each by its own hypotheses, and the pull request's description agrees with StochasticCalculus §10.2 at this head; the sections of StochasticCalculus this roadmap cites still state what is used after the merge of main. Two small corrections on the docstring's list of statements not made and one format note remain, none blocking. Left for a human: Ethier–Kurtz and Davis could not be read, the Lean file was not compared with the two prior Lean libraries, and whether the strong Markov property belongs in the Lean file.

## C01 — The docstring now says that the strong Markov property is statable and is left out for length, while the README's first headline is a strong Markov process

The module docstring of `TauCetiRoadmap/MarkovProcesses/Suggested.lean` (lines 36–39) says of §4.3 and §6.6 that "nothing is lacking, they are left out to keep this file short". That is true, and it is checked: the path form of §4.3 at a finite stopping time `τ` of `coordFiltration.rightCont`, with conclusion `(P x)[fun ω => G (Cadlag.shift (τ ω) ω) | hτ.measurableSpace] =ᵐ[P x] fun ω => ∫ ω', G ω' ∂(P (ω (τ ω)))` for bounded measurable `G` and a Markov family `P`, elaborates against this file in six lines with no new definition. But the first headline of the README is that a Feller semigroup "is the semigroup of a strong Markov process with paths in `D([0,∞);E)`", and `exists_fellerProcess` gives only `IsMarkovFamily`, the Markov property at deterministic times. An implementer who proves every statement of the file has not proved the headline.

Stating that one theorem beside `exists_fellerProcess` would close it; the entry for §6.6 can stay as it is.

## C02 — The reason given for the convergence theorems does not apply to §4.2

The same list (lines 40–43) groups §4.2 with §§8.1–8.4 and Layer 10 and gives as the reason that the approximating processes "live on other probability spaces, with their own filtrations (§§8.2–8.4, 10.1) or state spaces (§8.1)". In §4.2 (EK, Theorem 4.2.5) the approximants are Feller processes on the same `E`, so they are Markov families on `Cadlag E` like the limit. The statement elaborates against the file as it is: Feller semigroups `S n` and `T` with `⨆ t ≤ t₀, ‖S n t f − T t f‖ → 0`, Markov families `P n`, `Q` with those semigroups, initial laws `ν n → ν₀` tested on `E →ᵇ ℝ`, and the conclusion `∫ G ∂((ν n).bind (P n)) → ∫ G ∂(ν₀.bind Q)` for every `G : Cadlag E →ᵇ ℝ`.

Either state it, or take §4.2 out of that entry and say of it what the entry for §4.3 says.

## N01 — `Suggested.lean` imports another roadmap's module

Line 5 imports `TauCetiRoadmap.SkorokhodSpace.Suggested` for the topology of `Cadlag E`, which the pinned Tau Ceti lacks; the docstring says so. Every path-space statement is stated against a carrier outside the pins.

## Previous findings

- C01 — partly repaired: "nothing is lacking, they are left out to keep this file short"; the convergence entry now names the other probability spaces, filtrations and state spaces, which covers §§8.1–8.4 and Layer 10, not §4.2 (C01 and C02 above).
- C02 — repaired: the description has "It does not depend on MarkovProcesses, whose §6.9 identifies the two martingale problems. MarkovProcesses is listed as a consumer of §§1.2 and 2.2–2.4."
- C03 — repaired: "under a multistep minorization: on the absorbing set itself for Doeblin's bound, and on every level set of `V` for the drift theorem", and "one-step (at every point for Doeblin, on one sublevel set of `V` for Harris)".
- N01 — not repaired: the import of the SkorokhodSpace module stands (N01 above).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §12.1, Doeblin half of the comparison (changed) | `E = {0,1}`, `P(x,·) = αν + (1−α)δ_x`, `ν` uniform, `μ = δ₀` | `π = ν`; `μPⁿ = (1−(1−α)ⁿ)ν + (1−α)ⁿδ₀`; `sup_A` difference `(1−α)ⁿ/2 ≤ (1−α)ⁿ`; other roadmap with `n₀ = 1`, `M = αν`: `2(1−α)^m` on a distance of maximum 2 | same bound; "one-step at every point" is §12.1's hypothesis, "on the absorbing set itself" is §7.2's | none |
| §12.1, drift half of the comparison (changed) | FiniteGibbsPointProcesses §7.3 on main; its two-cycle Check | §7.3: every level set `(n, M)`-small, `n ≥ 1`; §12.1: `P(x,·) ≥ αν` on `{V ≤ R}` only. Two-cycle: drift forces `V ≤ C/(1−ρ) < R/2` at both points, then `ν = 0` | sentence true; §12.1's hypotheses fail on the two-cycle, no conflict | none |
| "the constants of Harris depend only on `ρ, C, α, R`" (changed) | statement of §12.1 above it | "`c < ∞` and `r ∈ [0,1)` depending only on `ρ, C, α, R`"; Doeblin's constant is `1 − α` | agrees; restricting the clause to Harris is right | none |
| docstring, §4.3 entry (changed) | probe statement of the path form at a finite stopping time | elaborates: `IsStoppingTime coordFiltration.rightCont`, `hτ.measurableSpace`, `Cadlag.shift (τ ω) ω`; needs `[LocallyCompactSpace E] [SecondCountableTopology E]` only as §4.2 does | "nothing is lacking" is true | C01 |
| docstring, convergence entry (changed) | probe statement of §4.2 (EK 4.2.5) on one `E` | elaborates with `Measure.bind`, `Cadlag E →ᵇ ℝ`, `IsMarkovFamily`, `IsFellerSemigroup`; no other probability space or state space occurs | reason does not cover §4.2 | C02 |

The rows of the previous review, of `fc68a67`, stand for the statements this change does not touch; no Lean statement changed (the diff of `Suggested.lean` is docstring lines only).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 12.1 | FiniteGibbsPointProcesses §7.2 | yes, on main | yes | comparison, not consumed; `E` `(n₀, M)`-small, given `π` |
| 12.1 | FiniteGibbsPointProcesses §7.3 | yes, on main | yes | every level set small for a power, `V ≥ 1` |
| 12.1 | StochasticCalculus §2.4 | yes, at this head | yes | local martingales, now through GeneralTheoryOfProcesses §2.6; the section was rewritten on main since the last review |
| 11.4 | StochasticCalculus §2.4 | yes, at this head | yes | same |
| 4.1 | StochasticCalculus §2.3 | yes, at this head | yes | bounded-time sampling for right-continuous martingales and the inequality for submartingales |
| 6.3 | StochasticCalculus §2.3 | yes, at this head | yes | same |
| 6.2 | StochasticCalculus §2.2 | yes, at this head | yes | upcrossings along countable dense sets, regularization |
| 4.5 | StochasticCalculus §1.2 | yes, at this head | yes | `exists_wienerMeasure` on `C(ℝ≥0, ℝ)`, vector case in the same section |

- Previous points checked at this head: 4 (3 small corrections, 1 format note); 2 repaired, 1 partly, 1 not (form).
- Roadmap sections opened: FiniteGibbsPointProcesses §§7.2, 7.3 on main; StochasticCalculus §§1.2, 2.2, 2.3, 2.4 and the change to §10.2, its consumers and references at this head; MarkovProcesses §§4.2, 4.3, 8.1, 8.3, 12.1.
- Declarations opened: `Cadlag.shift`, `Cadlag.stop`, `Cadlag.concat_stop_shift` in `TauCetiRoadmap/SkorokhodSpace/Suggested.lean` at this head; `MeasureTheory.IsStoppingTime` (`Mathlib/Probability/Process/Stopping.lean`, with `τ : Ω → WithTop ι`) and `MeasureTheory.Filtration.rightCont` (`Mathlib/Probability/Process/Filtration.lean`) at the pin.
- The dependency check printed `depcheck: 43 roadmaps, 145 edges, 0 problem(s)`; no upward or cyclic line.
- Elaboration of `TauCetiRoadmap/MarkovProcesses/Suggested.lean`: 8 `sorry` warnings, nothing else. Two probe statements elaborated with `sorry` as the only warning.
- Seeded sample: none of its fifteen sections lies in a changed passage; nothing rechecked.
- Pull-request text read against the head: agrees (StochasticCalculus changes only §10.2, its consumers and its references against main, so "Layers 0–3 are those of #6410, unchanged" holds). Changes outside the four folders of the pull request: none.

Overlap check: read FiniteGibbsPointProcesses, StochasticCalculus, SkorokhodSpace (the three the change bears on; LevyProcesses, PositiveSelfSimilarMarkovProcesses, LevyItoDecomposition as in the earlier reviews); Doeblin's and Harris's bounds for a given invariant law: FiniteGibbsPointProcesses §§7.2–7.3, with existence, uniqueness, uniform constants and continuous time in §12.1 here; the diffusion martingale problem: StochasticCalculus §10.2, identified with §6.1 by §6.9 here.

Source independence: changed passages only: 2 passages (the comparison paragraph of §12.1, the docstring's list) compared with 1 source, [HM], through the earlier reading of it, none shared; largest share EK, about 110 of about 176 locators, not readable; no layer added, removed or reordered, so the contents were not compared again.

Research link: §7.6 is Stroock's 1975 well-posedness theorem for Lévy generators; Layers 11–12 are what Benaïm, Le Borgne, Malrieu and Zitt (2012, 2015), Bierkens, Roberts and Zitt (2019) and Durmus, Guillin and Monmarché (2020, 2021) prove or start from, with Hairer and Mattingly (2011); rests on the README's references and the papers read.

Scope: mainstream mathematics — Ethier–Kurtz (Wiley, 1986), Davis (Chapman & Hall, 1993, not verified), Stroock (Z. Wahrsch. Verw. Gebiete 32, 1975), Hairer–Mattingly (Progress in Probability 63, Birkhäuser, 2011), Bierkens–Roberts–Zitt (Ann. Appl. Probab. 29, 2019); venues read in Crossref's records; none of the cited authors is the pull request's author.

## Not verifiable

- Ethier and Kurtz, *Markov Processes*, and Davis, *Markov Models and Optimization*: no legal copy, as in the earlier reviews; no changed passage adds a locator into either.
- [HM] was not opened again: the changed paragraph of §12.1 adds no locator.

Automatic checks set aside as false positives: the scan for TeX-only subscripts flagged 22 places (for instance in §§2.2, 4.3, 4.6, 6.9, 7.5, 7.6, 11.4); each lies inside an inline code span that runs over a line end, where `_{…}` is ASCII inside code as the house style asks.

## Source issues

- none

## For the human reviewers

- Not tested: the source with the largest share of locators, Ethier–Kurtz (about 110 of 176), and Davis could not be read; wording and arrangement were compared with the README's own locators only.
- Licence: the section "Prior formalization" of `TauCetiRoadmap/MarkovProcesses/README.md` says Layers 1–4 follow the layers of S. Armstrong's MarkovProcess (Apache-2.0) and that M. Cipollina's MCMC proves §12.1; the Lean file was not compared with either repository.
- The docstring of `TauCetiRoadmap/MarkovProcesses/Suggested.lean` (lines 36–39) says the strong Markov property is statable and left out for length; the README's first headline names it (C01).
