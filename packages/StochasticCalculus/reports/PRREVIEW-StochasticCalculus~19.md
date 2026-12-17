# Review of StochasticCalculus (pull request #6683 at d59ab1d)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 67 changed lines since `36dba3e`. The new mathematics of §10.2 (the martingale problem as an instance of MarkovProcesses §6.1, the restriction to locally bounded deterministic coefficients, the explosion example, the well-posedness regimes) was checked statement by statement and is sound, and the folder elaborates. One finding blocks: §10.2 now takes MarkovProcesses as a supplier while MarkovProcesses takes §10.2 as a supplier, so the two roadmaps supply each other and StochasticCalculus, which is on `main`, depends on a roadmap that is not. There are three small corrections and no format note; one point about an unreadable source is left to the human reviewers.

## R01 (P2) — §10.2 takes MarkovProcesses as a supplier, and MarkovProcesses takes §10.2 as a supplier: the two roadmaps supply each other

StochasticCalculus is on `main`; MarkovProcesses is added by this pull request and needs StochasticCalculus §§1.2, 2.2–2.4 and 10.2 (its §§7.5 and 10.1 assume the well-posed diffusion problem of §10.2), so it can only stand after StochasticCalculus in the order of suppliers. The head makes StochasticCalculus consume it in return: the new `*Needs:*` line of §10.2 (README lines 3237–3239) lists "MarkovProcesses §§1.2, 6.1, 6.3, 6.6, 6.8, 6.9", Scope and ownership says "MarkovProcesses Layer 6 supplies the general martingale problem" (line 3707), and the supplier contracts say "S10.2 consumes them" (line 3804 onwards). With MarkovProcesses placed after its last supplier, the dependency check reports this edge as upward (`UPWARD: StochasticCalculus (on main) -> MarkovProcesses` at README lines 3237 and 3707). No section cycle arises (the section checker reports 0 cycles for the folder), but the roadmap on `main` no longer has a single direction of supply, and it now waits for a roadmap that is not on `main`. The change also hands away a target that §10.2 has on `main`: "Prove conditional-law measurability and strong-Markov well-posedness" became "… are MarkovProcesses §§6.3 and 6.6".

The smallest repair keeps everything the change clarifies and moves the comparison to the later roadmap. In §10.2: state the martingale problem in this roadmap's own terms (a law on `C([0,∞);ℝ^d)` under which `f(X_t)−f(X₀)−∫Lf(X_s)ds` is a martingale for every `f ∈ C_c^∞`, for the locally bounded Borel coefficients the head names); keep the equivalence with weak SDE laws, the regimes and the explosion example; restore the sentence of `main` as a target proved here in those regimes (measurability of `x ↦ P_x` and the strong Markov property); drop the MarkovProcesses items from the `*Needs:*` line, the "supplies" clause of Scope and ownership and the "S10.2 consumes them" bullet. The identification of that problem with `IsMartingaleSolution` through `Cadlag.ofContinuous` is already stated in MarkovProcesses §6.9, which may cite §10.2; the Downstream consumers sentence the change adds then says all that this roadmap needs to say. The clause "for real λ>0 this is MarkovProcesses §1.2" is a remark about a statement §10.2 proves itself ("State and prove here"), not a need. Alternatively, move the well-posedness of the diffusion problem to a new section of MarkovProcesses that needs §§9.1–9.3 and 10.2, and let its §§7.5 and 10.1 cite that section.

## C01 — Ethier–Kurtz is cited twice in §10.2 and is not in the References

The change cites "Ethier–Kurtz, Corollary 5.3.4, p. 295" (line 3188) and "Ethier–Kurtz, Theorems 4.4.2, 4.4.6 and 4.6.1–4.6.3" (line 3212), but `## References` has no entry for the book, so a reader of this README cannot tell which work or edition the page number refers to. Add the entry (S. N. Ethier and T. G. Kurtz, *Markov Processes: Characterization and Convergence*, Wiley, 1986, with the locators and "for §10.2"), as MarkovProcesses gives it.

## C02 — The new `*Needs:*` line of §3.2 does not match the section in either direction

The line (lines 1346–1347) adds "§3.1 for the comparison and the general construction". §3.1 needs §2.5, so the whole of §3.2 now waits for Doob–Meyer, although the section opens by constructing the Brownian integral "independently of S2.5". In the other direction, §3.2 states `exists_isItoIntegral` and `itoIntegral_localMartingale` for locally Brownian-integrable `H` with a local-martingale conclusion: these use the definition and the localizers of §3.4 and the local martingales of §2.4, neither of which the line lists, while §3.4 needs §3.3, which needs §3.2. The line on `main` had the same omission; the change rewrote it. It would be enough to say in the line which part needs what ("the direct Brownian integral: Layers 0–1; the localized statements: §2.4 and the definitions of §3.4; the comparison and the general construction: §3.1"), or to state the localized statements and the comparison where they can first be proved, at the author's choice.

## C03 — The description does not say how this change is ordered with the open revision of the same README

Pull request #6410 also rewrites Layers 0–3 of this README, and a trial merge of the two heads conflicts in `TauCetiRoadmap/StochasticCalculus/README.md` (the moved `*Needs:*` lines of §§0.6 and 3.2–3.5 fall in text #6410 changes). The description's StochasticCalculus paragraph names neither the other pull request nor which of the two is rebased on the other. One sentence would do: "#6410 changes the same README; whichever merges second is rebased on the first, re-placing the `*Needs:*` lines of §§0.6 and 3.2–3.5."

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §10.2: the problem is `IsMartingaleSolution` for `{(f, Lf)}`, `f ∈ C_c^∞` | `b=0, σ=1`; `b=x²` | `L x² = ½·2 = 1`, MarkovProcesses §6.1 Check pins the same ½; `x² f'` bounded since `f` has compact support, so the boundedness clause of the definition holds | consistent | none |
| §10.2: restriction to locally bounded Borel coefficients | coefficient unbounded near a point | `Lf` then unbounded for some `f`; the definition's boundedness clause would exclude the pair; head restricts to locally bounded | consistent | none |
| §10.2: readings on `D` and on continuous paths agree (MarkovProcesses §6.9) | `ψ(z)=|z|⁴` near 0 | `½∂²|x−y|⁴ = 6|x−y|²`, 0 on the diagonal; `ψ(x−y)−ψ(0)>0` off it; Poisson generator gives `g(y,y)>0` | §6.9 states it for `a=σσ*`, locally bounded | none |
| §10.2: time-dependent coefficients through the space–time process (§6.8) | `A(t)f=½σ(t)²f''` | variance `∫₀ᵗσ²`; pairs `(fγ, γLf+fγ')` bounded since `γ` has compact support; initial clock needed, as "from every starting time" says | consistent | none |
| §10.2: well-posedness in regimes with global weak existence and uniqueness in law | `b=x², σ=0, X₀=1` | `x(t)=1/(1−t)`: `x' = (1−t)⁻² = x²`, explodes at `t=1`; `WellPosed` asks every initial probability, §9.1 allows arbitrary finite `F₀`-measurable data | true as stated | none |
| §10.2: strong Markov and measurability from MarkovProcesses §§6.3, 6.6 | hypothesis `A ⊆ C̄(E)×B(E)` | `f ∈ C_c^∞` is bounded continuous, `Lf` bounded Borel: the hypothesis holds; countable reduction stated there for locally bounded coefficients | statement sound; supply direction is R01 | R01 |
| §10.2: resolvent-range and graph density, "for real λ>0 this is MarkovProcesses §1.2" | `A=I` (semigroup `e^t`), `λ=1` | `R(1−A)={0}` and 1 is not in the resolvent set, so the head's hypothesis excludes it; Feller generators are contractive, every `λ>0` is in the resolvent set | consistent | R01 (not a need) |
| §0.6 `*Needs:*` | rate 2, time 3 | mean 6, variance 6 from StandardDistributions §1.4; tail identity in its Layer 2; `poissonMeasure_conv_poissonMeasure` and the projective-limit theorem exist at the pins | line matches the section | none |
| §3.2 `*Needs:*` | follow §3.1 → §2.5; `exists_isItoIntegral` | §3.1's block lists §2.5; the theorem's hypothesis is `LocallyBrownianIntegrable` (§3.4), conclusion a local martingale (§2.4) | over- and under-lists | C02 |
| §§3.3, 3.4, 3.5 `*Needs:*` | sections named in each text | §3.3 uses §§1.3, 3.1 (reached through §3.2); §3.4 uses §0.2 (through §3.3); §3.5 uses §§0.0, 0.6, 3.3, 3.4 | no missing edge in the order | none |
| Seeded sample: 3.4 localization | `H=2`; `H=1/√t`; `H=Z` Cauchy | energies `4T`; `∫₀¹ dt/t = ∞`; `TZ²` finite pathwise, infinite in expectation | Checks true; only the `*Needs:*` line is new | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.6 | StandardDistributions Layers 1–2 | yes, on `main` (§1.4; Layer 2 "Poisson tail") | yes | moments and tail identity |
| §10.2 | OneParameterSemigroups Part A | yes, completed roadmap | yes | generator and resolvent; text untouched |
| §10.2 | OperatorTheory/PolarDecomposition PD-C19–PD-C27 | yes, on `main` | yes | Moore–Penrose; text untouched |
| §10.2 | MarkovProcesses §1.2 | yes, in this pull request | yes, for contraction semigroups and `λ>0` | upward: R01 |
| §10.2 | MarkovProcesses §6.1 | yes, in this pull request | yes (`IsMartingaleSolution`, `WellPosed`) | upward: R01 |
| §10.2 | MarkovProcesses §6.3 | yes, in this pull request | yes (EK 4.4.2, 4.4.6, countable reduction) | upward: R01 |
| §10.2 | MarkovProcesses §6.6 | yes, in this pull request | yes (EK 4.6.1–4.6.3) | upward: R01 |
| §10.2 | MarkovProcesses §6.8 | yes, in this pull request | yes (space–time process, locally bounded in time) | upward: R01 |
| §10.2 | MarkovProcesses §6.9 | yes, in this pull request | yes (continuous paths for `L`, locally bounded `a, b`) | upward: R01 |
| Scope and ownership | MarkovProcesses Layer 6 | yes, in this pull request | yes | upward: R01 |

- Record: the README at the merge base and at the head have the same 11 layers and the same headings; no Lean declaration removed, added or restated. The one target of `main` that changes owner is in R01.
- Source locators checked against the text: 0 of the 2 new ones (both Ethier–Kurtz, unreadable); the sample's one section in the change (3.4) has no locator in its changed line.
- Library declarations opened at the pins: `ProbabilityTheory.poissonMeasure` and `poissonMeasure_conv_poissonMeasure` (Mathlib, `Probability/Distributions/Poisson/Basic.lean`), `TauCeti.Measure.exists_isProjectiveLimit_of_countable` (used in Tau Ceti), `IsMartingaleSolution`, `WellPosed` (MarkovProcesses `Suggested.lean`), `Cadlag.ofContinuous` (SkorokhodSpace `Suggested.lean`).
- Cross-roadmap citations resolved: 10 (table above); ScoreBasedDiffusion and FinancialMathematics on `main` cite §§10.2–10.3 for statements the head keeps.
- Dependency check as run with the merge order as it stands: `depcheck: 40 roadmaps, 149 edges, 0 problem(s)`; MarkovProcesses is not yet listed there. Placed after its last supplier: `UPWARD: StochasticCalculus (on main) -> MarkovProcesses (#496) at README lines [3237, 3707]`, `1 problem(s)`. Section checker on the folder: 0 cycles, 0 unresolved, 0 held, also against `main`.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 40 `sorry` warnings, nothing else. The Lean file is unchanged, so the one-tactic probe and the `#check` comparison were not repeated.
- Downstream use: well-posedness of the diffusion martingale problem (§10.2; used by MarkovProcesses §§7.5, 10.1 and ScoreBasedDiffusion), 5 clauses: operator `L` → §10.2; coefficients locally bounded Borel → §10.2; solution notion → MarkovProcesses §6.1 at the head (R01: to be stated here); weak existence and uniqueness in law → §§9.1–9.3; equivalence with weak laws → §10.2. Not statable in Lean at the pins (no diffusion law carrier), as the module docstring says.
- Overlap check: read GeneralTheoryOfProcesses and SemimartingaleIntegration (#6410), LevyProcesses, FinancialMathematics, PositiveSelfSimilarMarkovProcesses, BanachValuedMartingales, and MarkovProcesses and MarkovDiffusionOperators of this pull request; shared object: the martingale problem — general theory MarkovProcesses Layer 6, diffusion operator, weak-law equivalence and coefficient-specific well-posedness StochasticCalculus §10.2 (R01 for the direction); nothing else shared by the change.

Source independence: changed passages only; 4 passages of §10.2 compared with 0 sources (Ethier–Kurtz, which has both new locators, 2 of 2, could not be read; the passages were compared with MarkovProcesses §§6.1, 6.3, 6.8, 6.9, which state the same results in other words); no layer added, removed or reordered, so the arrangement was not compared.

Research link: §10.2 is the Stroock–Varadhan martingale-problem description of diffusions as in Ethier–Kurtz (1986), Chapters 4–5, and Karatzas–Shreve §5.4; it is a prerequisite of the jump-diffusion and diffusion-approximation theorems of MarkovProcesses §§7.5 and 10.1 and of ScoreBasedDiffusion; README sources and those roadmaps' citations.

## Not verifiable

- Ethier–Kurtz, Corollary 5.3.4 (p. 295) and Theorems 4.4.2, 4.4.6, 4.6.1–4.6.3: the book is behind the publisher's paywall (DOI 10.1002/9780470316658, access refused) and no legal copy is in the cache; the statements as restated in §10.2 and in MarkovProcesses §§6.3, 6.6 agree with each other and were checked for consistency only.
- Karatzas–Shreve §5.4 and Revuz–Yor, Chapter VII, §1 (untouched locators of §10.2): cited by locator, texts not held.
- Ownership against #6410 was read from its head as fetched locally, not from a checkout the review was given.

## Source issues

- none

## For the human reviewers

- **Not tested.** Both source locators the change adds are to Ethier–Kurtz (1986), which could not be read (README lines 3188 and 3212); wording and theorem numbers were not compared with the book.
- **Scope.** The change moves the proof of measurability of `x ↦ P_x` and of the strong Markov property for diffusion martingale problems from StochasticCalculus §10.2, on `main`, to the new MarkovProcesses §§6.3, 6.6 (README line 3210); R01 asks for the direction to be single, and which roadmap owns them is yours to confirm.
