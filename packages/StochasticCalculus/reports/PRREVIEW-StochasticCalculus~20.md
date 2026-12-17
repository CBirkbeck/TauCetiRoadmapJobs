# Review of StochasticCalculus (pull request #6683 at fc68a67)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 57 lines changed since `d59ab1d`. The one blocking finding of the previous review is repaired: §10.2 again states its martingale problem, its well-posedness, the measurability of `x ↦ P_x` and the strong Markov property in this roadmap's own terms, and no longer takes MarkovProcesses as a supplier; the restated mathematics was checked and is sound. Two small corrections remain, both about the pull request's description, none blocking; one unreadable source is left to the human reviewers.

## C01 — The description's StochasticCalculus paragraph describes the previous head

The description says "§10.2 states its diffusion martingale problem as an instance of MarkovProcesses §6.1 and cites MarkovProcesses for the general Markov and localization theorems." At this head §10.2 does neither: it defines the martingale problem itself, as a law on `C([0,∞);ℝ^d)` (README lines 3184–3189), proves measurability of `x ↦ P_x` and the strong Markov property itself (lines 3213–3217), and its `*Needs:*` line names no section of MarkovProcesses (lines 3239–3240). A reader of the description would expect a dependency that is no longer there. A sentence that would be right: "§10.2 now states its diffusion martingale problem explicitly (on continuous paths, for locally bounded Borel coefficients), the equivalence with weak solutions, and well-posedness with the strong Markov property in the nonexplosive regimes with uniqueness in law; it does not depend on MarkovProcesses, whose §6.9 identifies the two martingale problems."

## C02 — The description does not say how this change is ordered with the open revision of the same README

Pull request #6410 also rewrites Layers 0–3 of this README, and the two heads still conflict in `TauCetiRoadmap/StochasticCalculus/README.md` (the `*Needs:*` lines of §§0.6 and 3.2–3.5 fall in text #6410 changes). The description names neither the other pull request nor which of the two is rebased on the other. One sentence would do: "#6410 changes the same README; whichever merges second is rebased on the first, re-placing the `*Needs:*` lines of §§0.6 and 3.2–3.5."

## Previous findings

- R01 — repaired: §10.2 `*Needs:*` is "Layers 4.3, 6 and 9; 10.1; OneParameterSemigroups Part A; OperatorTheory/PolarDecomposition PD-C19–PD-C27"; the target "prove … that `x ↦ P_x` is measurable and that the solutions are strong Markov" is restored; Scope and contracts no longer name MarkovProcesses as supplier.
- C01 (Ethier–Kurtz missing from References) — repaired: References now opens with "S. N. Ethier and T. G. Kurtz, *Markov Processes: Characterization and Convergence*, Wiley, 1986: Corollary 5.3.4, p. 295 … for §10.2"; the other Ethier–Kurtz citation left with the repair of R01.
- C02 (`*Needs:*` of §3.2) — repaired: the line now says which part needs what: "§2.4 for the localized statements … whose localizers are defined in the localization section; §3.1 for the comparison and the general construction."
- C03 (order with #6410 unstated) — not repaired: the description is unchanged; written again as C02 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §10.2: a solution is a law on `C([0,∞);ℝ^d)` making `f(X_t)−f(X₀)−∫Lf` a martingale, `f ∈ C_c^∞` | `b=0, σ=1`; `b=x²`; wrong model `Lf=f″` | `Lf=½f″` bounded, Wiener measure solves it by Itô; `x²f′` bounded on `supp f`, so "martingale" is meaningful; `L x²=1` vs 2 pins the ½ (Check of §10.2) | well defined for locally bounded Borel coefficients | none |
| §10.2: time-dependent form (tests in `(t,x)`, `∂_t f` in `Lf`, start at every `s`) | `σ(t)`, `b=0`; `f=γ(t)x²` locally | `(∂_t+L)f = γ′x²+γσ(t)²`, giving `E X_t² = ∫σ²`; bounded since `f` has compact support in `(t,x)`; agrees with space–time reading of MarkovProcesses §6.8 | consistent | none |
| §10.2: well posed, `x ↦ P_x` measurable, strong Markov, where S9 gives global weak existence from every time and law plus uniqueness in law | `b=x², σ=0, X₀=1`; `b=σ=0` | `x(t)=1/(1−t)`, `x′=(1−t)⁻²=x²`, no global path: existence fails, as the text says; `b=σ=0`: `P_x=δ_x` constant path, measurable, Markov | true as stated; §9.1 allows arbitrary finite `F₀`-measurable data | none |
| §10.2: for `λ` in the resolvent set, `(λI−A)(D)` dense iff `D` graph-dense | `A=0, λ=1`; `A=I, λ=1` | `A=0`: `(λ−A)D=D`, graph norm = norm, both sides equal; `A=I`: `(1−A)D={0}` yet `D=X` graph-dense, but 1 is not in the resolvent set | hypothesis needed and present; deleted clause on MarkovProcesses §1.2 removes no result | none |
| §3.2 `*Needs:*` | `exists_isItoIntegral`; comparison with §3.1 | hypothesis locally Brownian-integrable (localizers of §3.4), conclusion local martingale (§2.4): now listed; §3.1→§2.5 confined to "the comparison and the general construction" | line matches the section | none |
| Downstream consumers: MarkovProcesses §6.9 identifies, §§7.5, 10.1 assume | read the three sections at this head | §6.9: "identifies the martingale problem of StochasticCalculus §10.2 … with the one of §6.1"; §7.5 and §10.1: "suppose … well posed (StochasticCalculus §10.2)" | sentence true | none |

Rows for untouched statements stand as in the previous review, of `d59ab1d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §10.2 | OneParameterSemigroups Part A | yes, completed roadmap ("Part A — Strongly continuous semigroups") | yes | generator and resolvent |
| §10.2 | OperatorTheory/PolarDecomposition PD-C19–PD-C27 | yes, on `main` (Milestone C3) | yes | Moore–Penrose equations, invertible case |

- Record: merge base and head have the same 11 layers and headings; no Lean declaration removed, added or restated; the target of `main` on conditional-law measurability and strong-Markov well-posedness is back in §10.2 with its statement.
- Source locators checked against the text: 0 of 1 in the changed passages (Ethier–Kurtz, Corollary 5.3.4, unreadable). None of the seeded sample's sections (0.0, 0.1, 0.4, 1.1, 1.5, 3.1, 3.3, 3.4, 4.2, 5.1, 6.5, 6.6, 7.4, 8.3, 9.2) is changed by this diff.
- Library and roadmap text opened: OneParameterSemigroups README Part A; PolarDecomposition README PD-C19, PD-C27; MarkovProcesses README §§6.9, 7.5, 10.1 and its supplier contract for StochasticCalculus ("§10.2 is not consumed").
- Cross-roadmap citations resolved: 2 supplier citations (table) and 1 downstream sentence (3 sections of MarkovProcesses).
- Dependency check: `depcheck: 39 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line. The README no longer names MarkovProcesses outside Downstream consumers.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 40 `sorry` warnings, nothing else. The Lean file is unchanged since `d59ab1d`, so the one-tactic probe and the `#check` comparison were not repeated.
- Changes outside the folder: none beyond the pull request's own folders (MarkovDiffusionOperators, MarkovProcesses, SkorokhodSpace).
- Overlap check: read GeneralTheoryOfProcesses and SemimartingaleIntegration (#6410), MarkovProcesses (this pull request), FinancialMathematics; shared object: the martingale problem — general theory on `D([0,∞);E)` MarkovProcesses Layer 6, diffusion problem on continuous paths with its well-posedness StochasticCalculus §10.2, identified in MarkovProcesses §6.9; one direction of supply.

Source independence: changed passages only; 3 passages of §10.2 compared with 0 sources (Ethier–Kurtz, which has the one locator of the changed passages, could not be read; the passages were compared with MarkovProcesses §§6.1 and 6.9, which word the same notions differently); no layer added, removed or reordered, so the arrangement was not compared.

Research link: §10.2 is the Stroock–Varadhan martingale-problem description of diffusions as in Ethier–Kurtz (1986), Chapters 4–5, and Karatzas–Shreve §5.4; it is a prerequisite of the jump-diffusion and diffusion-approximation theorems of MarkovProcesses §§7.5 and 10.1 and of ScoreBasedDiffusion; README sources and those roadmaps' citations.

Scope: mainstream mathematics — stochastic calculus (probability); headline targets in Karatzas–Shreve (Springer, 1998), Revuz–Yor (Springer, 1999), Protter (Springer, 2005), Ethier–Kurtz (Wiley, 1986), Mörters–Peres (Cambridge University Press, 2010); venues from the bibliographic records, publishers' pages not opened; no cited work is the pull request author's; the diff adds no target.

## Not verifiable

- Ethier–Kurtz, Corollary 5.3.4, p. 295: the book is behind the publisher's paywall and no legal copy is held; the statement as restated in §10.2 was checked for consistency with MarkovProcesses §6.9 only.
- Karatzas–Shreve §5.4 and Revuz–Yor, Chapter VII, §1 (untouched locators of §10.2): cited by locator, texts not held.

## Source issues

- none

## For the human reviewers

- **Not tested.** The one source locator in the changed passages is to Ethier–Kurtz (1986), Corollary 5.3.4 (README line 3191 and the new References entry), which could not be read; wording and number were not compared with the book.
