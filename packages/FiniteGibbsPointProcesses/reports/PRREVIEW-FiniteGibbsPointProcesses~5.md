# Review of FiniteGibbsPointProcesses (pull request #3229 at 0cd9a6a)

**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired and the repairs introduce no new defect. The text now names Mathlib's `Finset.instMeasurableSpace`, says how the roadmap's σ-algebra differs from it and that it is carried as a scoped instance, and proves the inclusion in `Suggested.lean`; `HasIntensity` now makes `ρ` measurable, which removes the counterexample to the composite-score theorem of 6.2. There is one small correction (a clause in the justification of the factorisation of 1.3) and no format note, none blocking. The choice of owner against the PointProcesses roadmap, a licence and the unread monograph remain with the human reviewers.

## C01 — In 1.3, the zero factor is the one that reaches the first prefix with `f = 0`, not the one after it

The bullet on `eq_mul_prod_papangelou` (README line 260) explains the case `f({x₁, …, xₙ}) = 0` by "the factor after the first prefix with `f = 0` is `0`". When that first prefix is the whole list there is no factor after it: for the list `a` with `f(∅) = 1` and `f({a}) = 0` the product is the single factor `papangelou f ∅ a = 0/1 = 0`. The factor that is always there and always `0` is the one that completes the prefix, `papangelou f {x₁, …, x_{k−1}} x_k = f({x₁, …, x_k}) / f({x₁, …, x_{k−1}}) = 0`. The statement itself is unaffected (it holds for every list, by induction on the last entry and heredity). "the factor that reaches the first prefix with `f = 0` is `0`" would be right.

## Previous findings

- R01 — repaired: "It is not Mathlib's global instance `Finset.instMeasurableSpace` … So `configMeasurableSpace` is a scoped instance, never a global one, and every target of this roadmap is stated with it in scope" (Conventions; 1.1 with a proved inclusion and a separating Check).
- R02 — repaired: `HasIntensity` is `Measurable X ∧ Measurable ρ ∧ ∀ g, …` (`Suggested.lean` lines 168–171), and 1.3 says "`X` and `ρ` are measurable"; the only consumer is `integral_compositeScore`.
- C01 (earlier) — repaired: `hl : l.Nodup` is gone, the README says "every list `x₁, …, xₙ` of points" and has a Check with the list `a, a`; one clause of the new justification is C01 above.
- C02 (earlier) — repaired: the entry on PointProcesses ends "transports each statement to the other form".
- N01 (earlier) — repaired: "the PointProcesses roadmap" in all five places; Downstream consumers opens "By subject, the consumers of this roadmap are".
- N02 (earlier) — repaired: the binder `[SigmaFinite (μ.withDensity …)]` is gone from `poissonConfigLaw_withDensity_eq`, which elaborates without it.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions and 1.1: the two σ-algebras on `Finset S` | `S = ℝ`, set `{∅}`; `S = ℕ` discrete; `S` countable without measurable singletons | `∅`, `{b}` agree on all tests `a ∈ ·`, `a ∈ A` countable, `b ∉ A`: not Mathlib-measurable; each `{x}` a countable intersection, both `⊤`; Mathlib's still `⊤`, hence the hypothesis | sound | none |
| `instMeasurableSpace_le_configMeasurableSpace` (proved) | preimage of `{x | a ∈ x}` under `toConfig` on `Fin n → S`; `n = 0` | `⋃ᵢ {xᵢ = a}`, a finite union of measurable sets; `∅` | elaborates, no `sorry`; `[MeasurableSingletonClass S]` kept in the type | none |
| `eq_mul_prod_papangelou` (1.3), without `Nodup` | `l = []`; `[a, a]`, `f(∅)=2, f({a})=3`; `[a]`, `f(∅)=1, f({a})=0`; `[a, b]`, `f({a})=0`; `f(∅)=0` | `f(∅)=f(∅)`; `2·(3/2)·1=3`; `1·0=0`; `1·0·0=0=f({a,b})` by heredity; both `0` by heredity | sound for every list | C01 (wording of the justification) |
| `HasIntensity` and `integral_compositeScore` (6.2) | `ρ = 1 + 1_N`, `N` Bernstein; `ρ = ∞` on `A ⊆ W`, `μ(A) > 0`, `ψ = 0` on `A`; `ψ ≡ 0` | excluded by `Measurable ρ`; `(ρ).toReal • ψ = 0` on `A` and the sum over points in `A` is `0`, both means agree; `0 = 0` | sound | none |
| `poissonConfigLaw_withDensity_eq` (1.3), binder dropped | `ρ ≡ 0`; `ρ ≡ c` | law `δ_∅`, density `e^{μW}·0^{n}`, mass `e^{μW}e^{−μW}=1` at `∅`; mass at `n` points `e^{−cμW}(cμW)ⁿ/n!` both sides | sound; `SigmaFinite.withDensity` supplies the instance for `ℝ≥0`-valued `ρ` | none |
| 5.4 Variational principle (sample; sentence on the source added) | Der17 Proposition 1 read; `β = 0`, `E_Q H = ∞` | source: `β ≥ 0`, mean energy allowed infinite; `0 · ∞` excluded here by integrability of `H` under `Q` | the sentence is supported; statement unchanged | none |
| 7.2, 7.3 against the two repositories newly cited | the Doeblin and Harris files at commit 581afc0 | bound `(1 − α)^(n / m)` on measurable sets under `α • ν ≤ (P ^ m) x` for all `x`; drift `γ V + K`, `K + γ R < R`, minorisation on `{V ≤ R}` | the README's description of them is accurate | none |

The rows for the untouched statements stand as in the previous review, of `f211b23`.

- Elaboration of `Suggested.lean` at this head: 53 `sorry` warnings and nothing else beside the output of the `#check` lines; the elaborated types of the five declarations the change touches were compared with the README (`eq_mul_prod_papangelou`, `HasIntensity`, `integral_compositeScore`, `poissonConfigLaw_withDensity_eq`, `instMeasurableSpace_le_configMeasurableSpace`): they agree.
- Library declarations opened at the pin: `Finset.instMeasurableSpace` and `measurable_finset_iff` (`Mathlib/MeasureTheory/MeasurableSpace/Constructions.lean` lines 1050 and 1059), `Set.instMeasurableSpace` (line 943).
- Source locators read against the text: 1 (Der17, Proposition 1 of the arXiv version, for the sentence added to 5.4). The other sampled sections are untouched by the change.
- External repositories read for the new paragraph of Prior formalization: or4nge19/MCMC at 581afc0 (`Doeblin.lean`, `Harris.lean`, `Finite/MetropolisHastings.lean`: the five named theorems are there, without `sorry`, as described; toolchain v4.34.1; Apache-2.0) and or4nge19/GibbsMeasure at 5700da9 (`Potential/GibbsRepresentation.lean`: Möbius sum over `Finset.powerset`; toolchain v4.34.1; Apache-2.0; the last quarter of that file was not read).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Padding: the one changed sorried statement, `eq_mul_prod_papangelou`, needs an induction with heredity and is not closed by one tactic (decided by reading); the new theorem is proved in place as a supporting step.
- The pull request's title and description agree with this head (53 `sorry`, three proved supporting steps, the scoped instance, the suppliers, the three repositories).
- No layer was added, removed or reordered; no cross-roadmap citation was added or changed.

Overlap check: read MarkovRandomFieldsAndAutoModels, SpatialPointProcessFoundations, PointProcesses, DeterminantalPointProcesses, SimulatedAnnealing, LangevinAndHamiltonianMonteCarlo, GibbsMeasuresAndTheIsingModel, MathematicalStatisticsFoundations as in the previous review; the change adds one object, the comparison of the two σ-algebras on `Finset S`, which no other roadmap states (UniformSpanningTreesAndTransferCurrents uses Mathlib's instance on a finite type, where the two coincide). Owners otherwise unchanged: carriers, Poisson process, Janossy measures, Mecke: SpatialPointProcessFoundations (cited); `mhKernel`: LangevinAndHamiltonianMonteCarlo (cited); densities, Papangelou intensity, Georgii–Nguyen–Zessin, hard core: this roadmap in the finite-set form, PointProcesses in the point-measure form (for the human reviewers).

Source independence: changed passages only: 1 passage compared with 1 source (Der17), none shared; largest share Møller and Waagepetersen (2004), 51 of 112 locators as counted by the previous review; contents not compared with it (text and table of contents not readable), and the arrangement was not compared again since no layer changed.

Research link: Layers 1–4 and 8 state the finite Gibbs and Markov point process theory of Ripley (1977) and Møller and Waagepetersen (2004, 2007); Layer 5 is Dereudre (2019), the finite-volume input to infinite-volume Gibbs point processes; Layer 7 is the Harris theorem as in Hairer and Mattingly (2008). Rests on the README's sources and on the texts of Dereudre and Hairer–Mattingly.

## Not verifiable

- Møller and Waagepetersen (2004): the publisher's page only; every locator into it (51) was checked for mathematical truth only, as in the previous review.
- Møller and Waagepetersen (2007), Ripley (1977), van Lieshout (2000, 2019), Gaetan and Guyon (2010): not readable legally; no locator read. The locator of 1.3 into van Lieshout (2019), Theorem 4.3, which the change keeps for the statement now made for every list, was not read.
- Dereudre (2019): read in the arXiv version, numbered 1–5 where the README has 5.1–5.5; the printed page 189 was not confirmed.
- The two errata the README reports (Møller and Waagepetersen (7.20) and Proposition 7.14(iii); Gaetan and Guyon, Theorem 5.8) could not be confirmed against the books.

Automatic checks set aside as false positives: the five mentions of the PointProcesses roadmap name it as a boundary and say it is not consumed, so it is not cited as a supplier; the section comment "Upstream names used in the README" at the end of `Suggested.lean` has no declaration under it, but heads a list of `#check` lines that pin library names, which the form allows.

## Source issues

- **Gap** in Der17 at Proposition 1 (arXiv version, pp. 10–11; Proposition 5.1 in print): the source says the Gibbs law minimises the free energy for all `β ≥ 0`, with the mean energy possibly infinite; it should exclude or give a convention for `β = 0` with infinite mean energy, where the term is `0 · ∞`; affects a stated result.
- **Gap** in Der17 at Proposition 2 (arXiv version, p. 11; Proposition 5.2 in print): the source says the mean energy is differentiable in `β` on the whole half-line; it should say `β > 0`, since at `β = 0` the mean energy of a hard-core energy under the Poisson law is infinite; affects a stated result.

## For the human reviewers

- Ownership: the PointProcesses roadmap (#417, Layer 5) states densities, Papangelou intensity, Georgii–Nguyen–Zessin and hard core on `PointMeasure S`; this one on `Finset S` (README, Scope and ownership). Which form is the library's is yours to decide.
- Licence: the README's Prior formalization says `Suggested.lean` shares names and statements with `MSSS/GibbsPointProcesses/` of github.com/bjbraams/lean-MSSS at commit 6826ba2 (the author's own repository); its licence was not read.
- Licence: the README now also cites or4nge19/MCMC and or4nge19/GibbsMeasure (both Apache-2.0 on their pages) as related proofs of 7.2, 7.3 and the combinatorics of 3.1; it does not say the Lean is adapted from them.
- Not tested: Møller and Waagepetersen (2004), the source with the largest share of locators (51 of 112), could not be read, nor its table of contents; wording and arrangement were not compared with it.
