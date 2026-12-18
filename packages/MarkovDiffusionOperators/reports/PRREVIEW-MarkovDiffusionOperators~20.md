# Review of MarkovDiffusionOperators (pull request #6683 at 09cbac8)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `72ea733` (0 lines), and this round read the pull request's title and description against the head. Accepted: the description's one sentence on this roadmap agrees with the 3-line change against `main` (two scope sentences that hand Markov processes, kernels, Feller semigroups, the martingale problem and convergence to MarkovProcesses, and Markov chains to two roadmaps on `main`), and each pointer still resolves at this head. There is no finding, no small correction and no format note. [BGL], the main source, remains unread, which is left to the human reviewers.

## Previous findings

The previous review (of `72ea733`) had no finding, no small correction and no format note; nothing was left to repair.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Scope pointer "the Ornstein–Uhlenbeck kernel semigroup … to OrnsteinUhlenbeckSemigroup", "kernels and the Chapman–Kolmogorov equation … to MarkovProcesses" (MarkovProcesses §2.1, `P (s + t) = (P t) ∘ₖ (P s)`) | OU kernels `P_t(x, ·) = 𝒩(e^{−t}x, 1 − e^{−2t})`, `s = t = 1` | mean `e^{−s}e^{−t}x = e^{−2}x`; variance `e^{−2}(1 − e^{−2}) + (1 − e^{−2}) = 0.1170 + 0.8647 = 0.9817 = 1 − e^{−4}` | kernel semigroup law holds; the object is a MarkovProcesses §2.1 semigroup, distinct from the `L²(μ)` semigroup of Layer 2 here | none |

The rows for the other statements stand as in the previous review, of `72ea733`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership, "It leaves to named owners" (line 314) | MarkovProcesses (no section) | in this pull request at this head: §2.1, Layers 4, 6 and 8 | yes: sub-Markov kernel semigroups with the composition law (§2.1), Feller processes (Layer 4), the martingale problem (Layer 6), convergence (Layer 8) | a scope pointer, not a `*Needs:*` edge; MarkovProcesses' downstream-consumers list names this roadmap as leaving these to it |
| Roadmap for a roadmap, "Model semigroups" (line 333) | MarkovProcesses; ContinuousTimeMarkovChains; MarkovChainsAndRenewal; StochasticCalculus; OrnsteinUhlenbeckSemigroup | first in this pull request, the others on `main` | yes: finite-state continuous-time chains; discrete-time chains on countable spaces; SDEs; the kernel semigroup | the last two pointers are text `main` already has |

- Source locators checked against the text: 0. Nothing changed, and the seeded sample (§§1.1, 1.2, 2.1–2.3, 4.1, 4.2, 9.1, 9.2) lies in untouched text whose source, [BGL], is unread.
- Library declarations opened at the pin: none needed; the change names no declaration.
- Cross-roadmap citations resolved: 5 (table above), each again at this head. MarkovProcesses mentions this roadmap twice (its Conventions and its downstream consumers), neither as a supplier: no cycle.
- Record: against the merge base the eleven layers keep ids and titles; no heading and no Lean declaration removed, added or restated. `main` has not changed the folder since the merge base.
- Elaboration of `TauCetiRoadmap/MarkovDiffusionOperators/Suggested.lean`: fourteen `sorry` warnings, nothing else; no `set_option`.
- Automatic checks at this head: all passed; the only note is the bare `import Mathlib`. Dependency check: `depcheck: 44 roadmaps, 151 edges, 0 problem(s)`; no upward or cyclic line. No file outside the pull request's four roadmap folders differs from `main`.
- The pull request's text: the title names MarkovProcesses, the new roadmap; the description says under "Changes to other roadmaps" that this roadmap is revised, "the scope now points to MarkovProcesses for Markov processes and the martingale problem", which is what the head shows (lines 314 and 333). The change removes or renumbers no section, no headline, no declaration and no supplier, so the description leaves nothing a reader must know unstated.
- Other open pull requests changing this roadmap: one, which merges cleanly.

Downstream use: not rerun (an incremental re-review; no statement, supplier or declaration changed).

Overlap check: read LogConcaveFunctionalInequalities, OrnsteinUhlenbeckSemigroup, GaussianIsoperimetryAndClusters, and MarkovProcesses in this pull request; the change shares nothing with the first three; with MarkovProcesses the only common ground is Markov semigroups: MarkovProcesses owns kernel and Feller semigroups, this roadmap the symmetric `L²(μ)` semigroup of a diffusion triple (Layer 2), and each text says so.

Source independence: changed passages only; none changed since `72ea733`, and the two scope sentences changed against `main` cite no source; 0 passages compared with a source, [BGL] being unread; largest share BGL (57 mentions, none added by the change); no layer added, removed or reordered, so the arrangement was not compared.

Research link: the roadmap states the Bakry–Émery `Γ₂` calculus and the Poincaré, logarithmic Sobolev and Bobkov inequalities under `CD(ρ, ∞)` of Bakry, Gentil and Ledoux (2014), with the Brascamp–Lieb inequality and the Helffer–Sjöstrand representation; CoulombAndRieszGases uses §9.2. Rests on the README; no source read.

Scope: mainstream mathematics — the headline targets are theorems of Bakry, Gentil and Ledoux, *Analysis and Geometry of Markov Diffusion Operators*, Grundlehren, Springer, 2014 (publisher, series and year verified in the Crossref record of its DOI); Brascamp–Lieb, J. Funct. Anal. 22 (1976), as the README lists it, not verified. The change adds no target.

Scope tests, made in full because the previous report carried no `Scope:` line. Field: probability and analysis (functional inequalities for symmetric diffusion semigroups). Published: every headline carries a [BGL] locator. Personal: the pull request's author owns the repository the Provenance section cites as a prior formalisation; no headline or notion rests on it, and no cited manuscript is the author's. Importance and fit: the Bakry–Émery theory, used by CoulombAndRieszGases §9.2 on `main`; the lowest rung meets Tau Ceti's `MeasureTheory.Measure.PoincareInequality`, `LogSobolevInequality` and its strongly continuous semigroups.

## Not verifiable

- [BGL]: recorded as uncertified and unread, so the seeded sample's locators in §§1.1, 1.2, 2.1–2.3, 4.1, 4.2, 9.1 and 9.2 were not checked against its text; all lie in untouched text.
- The journal venues of the other references (zbMATH pages refused the request): taken from the README's list.

## Source issues

- none

## For the human reviewers

- **Not tested.** [BGL] carries most of the README's citations (57 mentions) and remains unread; the change adds none, so wording and arrangement were not compared with it.
