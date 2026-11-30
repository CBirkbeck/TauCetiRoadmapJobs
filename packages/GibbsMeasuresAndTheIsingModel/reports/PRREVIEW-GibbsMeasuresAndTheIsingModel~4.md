# Review of GibbsMeasuresAndTheIsingModel (pull request #3327 at 7d76c93)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 144 changed lines since `ab26f20`. Accepted: no finding. The change rewrites *Prior formalization* as a map from Sections 1.1–5.3 to or4nge19/GibbsMeasure at commit 5700da9, adds one sentence to the scope section, rewraps two code spans and rewords the Georgii reference; every declaration the map names (59 by my count) was opened in that repository at that commit and each proves what the map says of it, in the setting the map describes. Two small corrections (one sentence about that repository's root module is false as written; three entries of the map are placed slightly wrongly) and two format notes, none blocking. Left for a human: the invitation to reuse an Apache-2.0 repository.

## C01 — "its root module imports every such file" is false at 5700da9: eleven files under `GibbsMeasure/` are reached from no import of the root module

In the second bullet of *Prior formalization* (README lines 695–696) the sentence is the evidence offered for "proves without `sorry`": a file the root module does not reach is not compiled by the default build, so the absence of `sorry` in its text says nothing. Following the imports of `GibbsMeasure.lean` transitively at 5700da9 reaches 469 of the 480 files under `GibbsMeasure/`. The eleven not reached include `GibbsMeasure/Model/PottsLargeStateSpace.lean` and `GibbsMeasure/Specification/SpontaneousMagnetization.lean`, which no file of the repository imports. The other half of the sentence holds: no file under `GibbsMeasure/` contains `sorry` or an axiom declaration.

No entry of the map is affected: every file the map cites is among the 469. The smallest repair is to say what the pull request's description already says: "and its root module imports, directly or transitively, every file cited below".

## C02 — Three entries of the map point slightly beside the declaration

A reader who opens the files named for a section does not find these declarations there, or finds a wider statement than the map announces.

- 1.3 names `Specification/LocalLimits.lean`, `GibbsKernel.lean` and `ExtremeDecomposition.lean`, but ae_mem_extremePoints_G_gibbsKernel is in `Specification/ExtremeCorollaries.lean` (line 212).
- 2.1 names `Specification/Existence.lean`, `InvariantExistence.lean` and `ExtremeCorollaries.lean`, but limitGibbs_subset_GP is in `Specification/LocalLimits.lean` (line 138).
- 4.3 opens "on `ℤ²` at zero field only", and its last sentence cites plusMag_mono; that theorem (`Model/LebowitzMartinLof.lean`, line 319) is stated on any countable locally finite graph for `J ≥ 0` and any field `h ≥ 0`. Only the equivalence with non-uniqueness is restricted to `ℤ²` at zero field.

Adding the two file names, and "(on any graph, for `h ≥ 0`)" after plusMag_mono, would settle it.

## N01 — The map's "gibbsKernel" (1.3) is not this roadmap's `gibbsKernel` (2.2)

In that repository gibbsKernel is the tail-measurable kernel of Georgii (7.25) (`Specification/GibbsKernel.lean`, line 246); in this roadmap `gibbsKernel` is the Boltzmann kernel of a potential. The entry does say "tail-measurable kernel"; "that repository's gibbsKernel, which is not the kernel of 2.2" would remove the clash for a reader who searches the README for the name.

## N02 — Untouched text: README, *Exact supplier contracts*, DimerModelsAndLozengeTilings bullet (lines 646–647), "`Γ` does not enter them"

This is the format note of the previous review, still standing: §§4.4–4.5 define `Subshift` through `Γ`; what their proofs do not use is the supplier's standing hypotheses on `Γ`. "since those hypotheses do not enter them" would say that. The pull request does not touch this passage.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Setting: "`true` the spin `+1`, the opposite of the Conventions" | `spin` at `Model/Ising.lean` line 50; README Conventions line 90 | repository: `spin true = 1`; here: `spin true = −1` | true | none |
| Setting: "its field `h` at inverse temperature `β` is the field `βh` here" | one-site kernel; repository `β = 2`, `h = 0.5` | weight `exp(−β·(−hσ)) = e^{σ}`, `P(+) = 0.8808`; README Check of 2.2 at `h = 1`: `0.8808` | true | none |
| 1.1, 1.2: density, tail determination, both directions, (7.9), separation, constants | statements at `Extremal.lean` 347, 197, 389; `ExtremeCorollaries.lean` 69, 113; `Structure.lean` 128, 156 | `rnDeriv =ᵐ` tail-measurable `g`; iff with `∀ᶠ Λ`, `|μ(A∩B) − μ(A)μ(B)| ≤ ε`; tail `A` with masses `1`, `0` | match the items named; (7.9) is stronger (eventually every `Λ`) | none |
| 1.3: weak convergence "gives the first item, since cylinder events are clopen" | cylinder `C` in a finite discrete product | `∂C = ∅`, so `γ_{Λ_n}(C|ω) → μ(C)` on the one full set of `ω` | true | none |
| 1.3: kernel form of the decomposition | `IsPAKernel` (`PAKernel.lean` 42), `isPAKernel_gibbsKernel`, `ae_mem_extremePoints_G_gibbsKernel`, `exists_unique_weight_extremePoints` | version of `μ[1_A|𝓣]` for every `μ ∈ G`, values in `G`; a.s. extreme; `∃!` weight with `join w = μ`; `StandardBorelSpace E`, one `ν₀ ∈ G` | as described | C02 (file) |
| 2.1: (4.17), (4.22), finite `E`, (7.30) | `LocalLimits.lean` 138, `Existence.lean` 312, `InvariantExistence.lean` 194, `ExtremeCorollaries.lean` 430 | `limitGibbs ⊆ GP`; `∃ μ ∈ GP` under local equicontinuity; equicontinuity for `[Finite E]`; `GP = closure(convex combos)` | as described | C02 (file) |
| 3.1: "the same half total variation (unifDist)" | `Bern(p)`, `Bern(q)` | `sup_A (α₁A − α₂A) = |p − q|`; `ℓ¹` distance `2|p − q|` | true | none |
| 3.1: the high-temperature hypothesis implies that of (8.8) | README: `∑(|B|−1)‖Φ_B‖ ≤ b`, `2βb < 1`; Ising `d = 2`, `b = 4` | `β∑(|B|−1)δ(Φ_B) ≤ 2βb < 1 < 2`; Ising: README `β < 0.125`, repository `8β < 2`, `β < 0.25` | true | none |
| 3.2: (8.40) "differs from the bound `D` … and contains the finite-range item" | nearest-neighbour chain, `M = β`; range `R`, `|Φ_B| ≤ M` | spanning sets of `i`: `{i, i+1}`, sum `2β` (while `D = 4β`); general: at most `2^{2R}` sets, each `δ ≤ 2M` | true | none |
| 3.2: negative control is (6.4) on `ℕ` | `exists_G_isingChainSpecification_eq`, `exists_ne_mem_G` | `J_n > 0`, `∑ e^{−2J_n} < ∞` gives `μ₊ ≠ μ₋`, `G = [μ₋, μ₊]`, sites `ℕ` | as described | none |
| 4.1–4.3: domination, plus state, flip, criterion | `IsingFKG.lean` 290, 305; `PlusPhase.lean` 340–794; `LebowitzMartinLof.lean` 319, 459 | `J ≥ 0`, `β ≥ 0`; flip at `(latticeGraph 2) 1 0 b`; `Nontrivial GP ↔ 0 < m`; no FKG, extremality or field monotonicity found by search | as described | C02 (`plusMag_mono`) |
| 5.1: one dimension and `2d tanh|βJ| < 1` | `MarkovChain.lean` 4212; `CriticalTemperature.lean` 107 | `∃!` for all real `J, h, β` on `hasse ℤ`; `∃!` under `2 * d * tanh |β * J| < 1`, any `h` | as described | none |
| 5.2: `r'` "is not the `δ` of 5.2"; threshold `β ≥ log 3` | `β = log 3`; `β = 0.88` | `r'(log 3) = (1/9)/(2/3)² = 0.25`, `δ(log 3) = 0.0556`; `r'(0.88) = 0.7348 > ½`, `δ(0.88) = 0.4954`; `log 9 ≤ 2b ⇔ b ≥ 1.0986` | true; `0.88` indeed not reachable with `r'` | none |
| 5.3: `artanh(1/4) ≤ β_c ≤ log 3`, infimum of non-uniqueness | `SharpCriticalTemperature.lean` 143, 220 | `sInf isingNonUniqueness` in `ℝ`; bracket `[0.2554, 1.0986]`; Onsager `0.4407` inside | as described | none |
| "its root module imports every such file" | transitive imports of `GibbsMeasure.lean` at 5700da9 | 480 files, 469 reached, 11 not; every cited file reached | false as written | C01 |
| First bullet: main of `YaelDillies/gibbs-measure` at 8543dfa has no existence theorem, extremal theory, Dobrushin criterion or Ising model | file list at that commit | 25 Lean files: `Specification.lean`, three `Prereqs` files, Mathlib additions; branch `main` is at 8543dfa | true | none |

- Declarations opened in or4nge19/GibbsMeasure at 5700da9 (the head of its default branch): 59, each at its file and line; all Georgii numbers quoted in the map agree with that repository's docstrings.
- Repository facts checked: Lean `v4.34.1`, Mathlib `v4.34.1`, Apache-2.0, a GitHub fork of `YaelDillies/gibbs-measure`; no `sorry` and no axiom under `GibbsMeasure/`.
- Source locators checked against a text: none new; the change adds no locator into a book. The seeded sample (1.1–5.3) falls in the change only through the map's entries, each checked as above.
- Library declarations at the pin: `MeasureTheory.tendsto_ae_condExp_iInf` present in the pinned Tau Ceti; no `Probability/Gibbs` directory there, so "Tau Ceti has no specification, Gibbs measure or Ising model" still holds.
- Cross-roadmap citations: none added or changed; no id dropped; record comparison with the README at the merge base: 5 layers, none removed, retitled or added, no item removed.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` (unchanged by the pull request) elaborates with exit 0, `sorry` the only warning (33); nothing changes outside the folder.
- The pull request's title and description agree with the head (README only; no target, name, locator or section changed; the description's own claim about imports is the correct, narrower one).

Overlap check: read ConstructiveFieldTheoryPhi4, MarkovRandomFieldsAndAutoModels (where they name this roadmap), DimerModelsAndLozengeTilings and BernoulliPercolation as cited here; the change adds no object, so nothing new is shared; specifications and the tail σ-algebra remain owned by DimerModelsAndLozengeTilings Layer 4, the surrounding dual cycle and path count by BernoulliPercolation, both cited here. GlauberDynamicsOfTheIsingModel, CurieWeissModel, HopfieldModelThermodynamics and ClassicalErgodicTheory were not reread.

Source independence: changed passages only; 12 passages of the map compared with the docstrings of 1 source (or4nge19/GibbsMeasure at 5700da9), none shared beyond formulas and declaration names; largest share of the README's locators Friedli–Velenik, unchanged by this pull request; the change adds, removes or reorders no layer, so the contents were not compared again. Georgii's book and Friedli–Velenik could not be read.

Research link: Layers 1–3 are the Dobrushin–Lanford–Ruelle theory as in Friedli–Velenik (2017), Chapter 6, Ruelle (2004), Chapter 1, and Georgii (2011), whose Chapters 4, 6, 7 and 8 the cited formalization by M. Cipollina follows; Layer 5 is Peierls' argument. Rests on the README and the repository read.

## Not verifiable

- Georgii, *Gibbs Measures and Phase Transitions*: not read; the numbers the map quotes were checked against the repository's docstrings, as the README says they are taken, not against the book.
- That the negative control of the Checks of Layer 2 (Friedli–Velenik, Exercise 6.15) is the specification of Georgii's Example (4.16): Friedli–Velenik's text was not available from a legal place in this review; the repository's example (one particle at a uniformly random site, no Gibbs measure, not quasilocal) matches the README's description of the Check.
- "Not there" claims (boundary insensitivity, FKG, extremality and ergodicity of the plus state, field monotonicity, `0.88`, `d = 1` for `β_c`): supported by searches of declaration names and statements, which cannot exclude a statement under an unexpected name.

Automatic checks set aside as false positives: the scanner for names that may not be cited as suppliers flagged PointProcesses in a sentence of the scope section (untouched by this pull request) that says that roadmap's notion is a different one and is not used.

## Source issues

- none

## For the human reviewers

- Licence: the README now says an implementer "may reuse or adapt" or4nge19/GibbsMeasure (Apache-2.0, a fork of `YaelDillies/gibbs-measure`, README lines 567–568 and 692); whether Apache-2.0 material may enter the library is yours to decide.
- Not tested: the Georgii numbers in *Prior formalization* were compared with the repository's docstrings only; the book was not read.
