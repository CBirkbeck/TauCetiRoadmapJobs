# Review of MarkovDiffusionOperators (pull request #6683 at 72ea733)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 3 changed lines since `36dba3e`. Accepted: the change touches only the scope section, where it hands Markov processes, transition kernels, Feller semigroups and processes, the martingale problem and convergence of processes to MarkovProcesses (added by this pull request) and Markov chains to two roadmaps on `main`; each pointer was checked against the named roadmap and each names an owner that states the object. No statement, layer or Lean declaration changes; there is no finding, no small correction and no format note. [BGL], the main source, remains unread, which is left to the human reviewers.

## Previous findings

The previous review (of another pull request's head) had no finding, no small correction and no format note; nothing was left to repair.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Scope pointer "transition kernels and the Chapman–Kolmogorov equation … to MarkovProcesses" (MarkovProcesses §2.1, `P (s + t) = (P t) ∘ₖ (P s)`) | Brownian kernels `𝒩(x, t)`; killed kernels `e^{−t}𝒩(x, t)` | Composition: variances add, `s + t`; masses multiply, `e^{−s}e^{−t} = e^{−(s+t)}`, at `t = 1` mass `≈ 0.368 < 1` | semigroup law holds; sub-Markov case admitted, matching §2.3 here (`P_t 1 ≤ 1`) | none |
| Scope pointer "Markov chains to ContinuousTimeMarkovChains" against the two-point Check of §1.1 (line 60) | `Lf(x) = f(1−x) − f(x)`, `f = 1_{1}` | `Q = [[−1, 1], [1, −1]]`, rows sum to 0. `Γ(f) = ½(Lf² − 2fLf) = (f(1) − f(0))²/2 = 1/2`; `Γ(f², f) = 1/2`, `2fΓ(f) = 1` at `x = 1` | Check true; a chain generator is not a diffusion triple, so chains lie outside this roadmap as the pointer says | none |
| "Model semigroups: the Fokker–Planck equation of a triple" stays a future topic | `L = Δ` on `ℝ`, Lebesgue measure | symmetric `L`: adjoint equation `∂ₜρ = Δρ`, the same heat equation; MarkovProcesses states only the weak forward equation `∫f dμ_t − ∫f dμ_0 = ∫_0^t∫Af dμ_s ds` for Feller `A` | no double ownership: the density form for a triple is not a MarkovProcesses target | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership, "It leaves to named owners" (line 314) | MarkovProcesses (no section) | in this pull request, Layers 2, 4, 6, 8 and its scope section | yes: transition semigroups of kernels (§2.1), Feller semigroups and processes (Layer 4), the martingale problem (Layer 6), convergence (Layer 8) | a scope pointer, not a `*Needs:*` edge; MarkovProcesses names this roadmap as leaving these to it |
| Roadmap for a roadmap, "Model semigroups" (line 333) | MarkovProcesses; ContinuousTimeMarkovChains; MarkovChainsAndRenewal; StochasticCalculus; OrnsteinUhlenbeckSemigroup | first in this pull request, the others on `main` | yes: finite-state continuous-time chains; discrete-time chains on countable spaces; SDEs; the kernel semigroup | the last two pointers are unchanged text |

- Source locators checked against the text: 0. The change adds no locator, and the seeded sample (§§1.1, 1.2, 2.1–2.3, 4.1, 4.2, 9.1, 9.2) lies wholly in untouched text whose source, [BGL], is unread.
- Library declarations opened at the pin: none needed; the change names no declaration.
- Cross-roadmap citations resolved: 5 (table above). MarkovProcesses mentions this roadmap twice (its Conventions and its downstream consumers), neither as a supplier, so no cycle.
- Record: against the merge base the eleven layers keep ids and titles; no heading and no Lean declaration removed, added or restated. The bold label "Markov processes and model semigroups" of the future-roadmaps list becomes "Model semigroups"; it carries no id and no other roadmap cites it.
- Elaboration of `TauCetiRoadmap/MarkovDiffusionOperators/Suggested.lean`: fourteen `sorry` warnings, nothing else; no `set_option`. The file is unchanged from `main`.
- Automatic checks at this head: all passed; the only note is the bare `import Mathlib`. Dependency check: `depcheck: 38 roadmaps, 135 edges, 0 problem(s)`; no upward or cyclic line. No file outside the pull request's four roadmap folders differs from `main`.
- The pull request's text: its line on this roadmap ("the scope now points to MarkovProcesses for Markov processes and the martingale problem") agrees with the head.
- Other open pull requests changing this roadmap: one, which merges cleanly.

Downstream use: not rerun (a review of the change; no statement, supplier or declaration changed).

Overlap check: read LogConcaveFunctionalInequalities, OrnsteinUhlenbeckSemigroup, GaussianIsoperimetryAndClusters, and MarkovProcesses in this pull request; the change shares nothing with the first three; with MarkovProcesses the only common ground is Markov semigroups: MarkovProcesses owns kernel and Feller semigroups, this roadmap the symmetric `L²(μ)` semigroup of a diffusion triple (Layer 2), and each text says so.

Source independence: changed passages only; 2 changed passages read (the two scope sentences), 0 compared with a source, since they cite none and [BGL] is unread; largest share BGL (56 citations, none added by the change); no layer added, removed or reordered, so the arrangement was not compared.

Research link: the roadmap states the Bakry–Émery `Γ₂` calculus and the Poincaré, logarithmic Sobolev and Bobkov inequalities under `CD(ρ, ∞)` of Bakry, Gentil and Ledoux (2014), with the Brascamp–Lieb inequality and the Helffer–Sjöstrand representation; CoulombAndRieszGases uses §9.2. Rests on the README; no source read.

## Not verifiable

- [BGL]: recorded as uncertified and unread, so the seeded sample's locators in §§1.1, 1.2, 2.1–2.3, 4.1, 4.2, 9.1 and 9.2 were not checked against its text; all lie in untouched text.

## Source issues

- none

## For the human reviewers

- **Not tested.** [BGL] carries most of the README's citations (56) and remains unread; the change adds none, so wording and arrangement were not compared with it.
