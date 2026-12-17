# Review of MarkovProcesses (pull request #6683 at fc68a67)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, since §12.1 and the scope paragraph now cite FiniteGibbsPointProcesses §§7.2–7.3 and say what §12.1 adds, and the comparison they make agrees with that roadmap on main. The other repairs (the StochasticCalculus §10.2 edge, the wording on sources, `PDMPData`, the Lean names in the README, the Harris locator) are in place and introduce no false statement; `Suggested.lean` elaborates with `sorry` as its only warning. There are three small corrections and one format note, none blocking. Left for a human: Ethier–Kurtz and Davis could still not be read, and the Lean file was not compared with the two prior Lean libraries the README names.

## C01 — Two entries of the docstring's list of statements not made name a carrier that is available

The list added to the module docstring of `TauCetiRoadmap/MarkovProcesses/Suggested.lean` is headed "Not stated here, with what each lacks" (lines 34–44). For the convergence theorems the entry gives no lack: it says the statement "would fit beside `exists_fellerProcess`", so a reader is told in the same line that the theorem is absent for want of something and that nothing is wanting. For the strong Markov property and localization the entry gives "stopping times and stopped laws on `Cadlag E`", while Mathlib has `MeasureTheory.IsStoppingTime` for the filtration `coordFiltration` of this file, and the imported SkorokhodSpace file declares `shift`, `stop` and `concat_stop_shift` (its §1.5).

Either would do: state the convergence theorem of §4.2 (weak convergence of the laws when the semigroups converge) and the strong Markov property of §4.3 beside `exists_fellerProcess`, or say for each what is in fact missing (for §8.1, say, the maps into a varying state space; for §4.3 the σ-algebra at a stopping time on path space, if that is the obstacle).

## C02 — The pull request's description still says that StochasticCalculus §10.2 is stated through MarkovProcesses

The description has: "§10.2 states its diffusion martingale problem as an instance of MarkovProcesses §6.1 and cites MarkovProcesses for the general Markov and localization theorems." At this head §10.2 of `TauCetiRoadmap/StochasticCalculus/README.md` defines its problem on `C([0,∞);ℝ^d)` in its own words, proves measurability of `x ↦ P_x` and the strong Markov property itself, and its `*Needs:*` line no longer names MarkovProcesses; the only mention left is in its downstream consumers. A text that would be right: "StochasticCalculus: §10.2 keeps its own diffusion martingale problem on continuous paths; MarkovProcesses §6.9 identifies it with the general one, and §§7.5 and 10.1 take its well-posedness as a hypothesis. StochasticCalculus lists MarkovProcesses as a consumer of §§1.2 and 2.2–2.4."

## C03 — The comparison paragraph of §12.1 describes Doeblin's bound of the other roadmap by the hypotheses of its drift theorem

In §12.1 (lines 2271–2273) the two theorems of FiniteGibbsPointProcesses §§7.2–7.3 are said to hold "under a multistep minorization on every level set of `V`". That is §7.3. Its §7.2 has no `V`: the absorbing set itself is `(n₀, M)`-small. Likewise "the minorization is one-step on one sublevel set" describes Harris's theorem here, not Doeblin's, whose minorization holds at every point. "under a multistep minorization, on the absorbing set for Doeblin's bound and on every level set of `V` for the drift theorem" would say what is there.

## N01 — `Suggested.lean` imports another roadmap's module

Line 5 still imports `TauCetiRoadmap.SkorokhodSpace.Suggested` for the topology of `Cadlag E`, which the pinned Tau Ceti lacks; the docstring says so. Every path-space statement is therefore stated against a carrier outside the pins.

## Previous findings

- R01 — repaired: §12.1 has "FiniteGibbsPointProcesses §§7.2–7.3 proves the convergence bounds of these two theorems for a Markov kernel with a given invariant law"; the scope paragraph claims only what lies "beyond" them. Wording of the Doeblin half: C03.
- C01 (previous) — repaired: §10.2 is gone from the `*Needs:*` lines of §§7.5 and 10.1 and from the Dependencies of Layers 7 and 10; the contract says it "is not consumed"; StochasticCalculus §10.2 no longer needs this roadmap.
- C02 (previous) — repaired: "with Ethier and Kurtz as the main source" and "**Piecewise-deterministic Markov processes** (Davis)".
- C03 (previous) — repaired: §11.1 says the structure of `Suggested.lean` "is the special case of one component `E = ℝ^d` with no boundary, a globally Lipschitz field and a bounded rate".
- C04 (previous) — partly repaired: the docstring lists five groups not stated; two entries name a carrier that exists (C01 above).
- N01 (previous) — repaired: each of the 24 Lean names now occurs in the README, on a line at its section; `IsPositiveSemigroup.kernel` is "to be named".
- N02 (previous) — not repaired: the import of the SkorokhodSpace module stands (N01 above).
- N03 (previous) — repaired: "**Harris** ([HM], Theorem 1.2 under Assumptions 1–2, with Theorem 1.3 for the constants)".

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §12.1 Harris against FiniteGibbsPointProcesses §7.3 (the new comparison) | deterministic two-cycle on `{0,1}`, the other roadmap's Check | drift gives `V(0) ≤ ρ²V(0) + (1+ρ)C`, so `V ≤ C/(1−ρ) < R/2` at both points; then `δ₀ ≥ αν` and `δ₁ ≥ αν` force `ν = 0` | hypotheses of §12.1 fail; no conflict with its "not ergodic" Check | none |
| §12.1 Doeblin against FiniteGibbsPointProcesses §7.2 | `n₀ = 1`, `M = αν`, whole space | there `2(1 − α)^m` for a distance with maximum 2; here `(1 − α)ⁿ` for `sup_A`, half of it | same bound | C03 (wording) |
| "given invariant law, absorbing set of full measure" (§12.1, new) | signatures of the two declarations on main | hypotheses `κ.Invariant π`, `π Eᶜ = 0`, `κ x Eᶜ = 0` on `E`; small sets: `∀ R, ∃ n > 0, ∃ M ≠ 0` | the sentence is true for §7.3; §7.2 has `E` small | C03 |
| weights of the two drift theorems | `V' = 1 + V` | `PV' ≤ ρV' + (C + 1 − ρ)`; `|f| ≤ V'`, bound `c rⁿ V'(x)`: the form of §7.3 with `V' ≥ 1` | "the weighted contraction is the same" holds | none |
| §6.9, last sentence of the second item (changed) | StochasticCalculus §10.2 at this head | law on `C([0,∞);ℝ^d)`, `f ∈ C_c^∞`, coefficients locally bounded Borel, so `Lf` bounded Borel as §6.1 asks | identification is between the stated objects | none |
| §11.1 sentence on `PDMPData` (new) | fields of the structure | one `ℝ^d`, `∃ K, LipschitzWith K field`, `rate ≤ C`, no boundary data | as the sentence says | none |

The rows of the previous review, of `d59ab1d`, stand for the statements this change does not touch; no Lean statement changed (the diff of `Suggested.lean` is twelve docstring lines).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 12.1 | FiniteGibbsPointProcesses §7.2 | yes, on main | yes | cited for comparison, not consumed; C03 |
| 12.1 | FiniteGibbsPointProcesses §7.3 | yes, on main | yes | given `π`, absorbing set, every level set small for a power |
| 12.1 | StochasticCalculus §2.4 | yes | yes | unchanged; local martingales |
| 6.9 | StochasticCalculus §10.2 | yes, at this head | yes | problem on continuous paths, defined there |
| 7.5 | StochasticCalculus §10.2 | yes, at this head | yes | pointer in the statement to where the hypothesis is proved; no longer a need |
| 10.1 | StochasticCalculus §10.2 | yes, at this head | yes | same; no longer a need |
| scope paragraph | FiniteGibbsPointProcesses §§7.2–7.3 | yes, on main | yes | |
| 4.2 | SkorokhodSpace §2.6 | yes, at this head | yes | tight laws and finite-dimensional laws on a dense set of times give convergence in law |
| 4.2 | SkorokhodSpace §2.9 | yes, at this head | yes | tightness through `f ∘ X_n`, `f ∈ C₀(E)`, and the embedding of `D([0,∞);E)` in `D([0,∞);E^Δ)` |
| 4.2 | SkorokhodSpace §2.10 | yes, at this head | yes | tightness from martingale approximations; its remark on adjoining constants covers `C₀(E)` |
| 6.1 | SkorokhodSpace §1.4 | yes, at this head | yes | evaluations Borel, `(x, t) ↦ x(t)` jointly measurable, for separable `E` |
| 6.3 | SkorokhodSpace §1.2 | yes, at this head | yes | `Cadlag E` Polish for complete separable `E`, as the third item uses |
| 6.3 | SkorokhodSpace §1.4 | yes, at this head | yes | finite-dimensional sets a separating π-system; equal finite-dimensional laws give equal measures |
| 6.3 | StochasticCalculus §2.3 | yes, at this head | yes | bounded-time optional sampling of right-continuous martingales |
| 6.5 | SkorokhodSpace §2.6 | yes, at this head | yes | as for 4.2 |
| 6.5 | SkorokhodSpace §2.9 | yes, at this head | yes | as for 4.2 |
| 6.5 | SkorokhodSpace §2.10 | yes, at this head | yes | relative compactness of the approximating jump processes |
| 6.7 | SkorokhodSpace §1.5 | yes, at this head | yes | `shift`, `stop`, `concat` measurable, `concat s (stop s x) (shift s x) = x` |
| 6.9 | SkorokhodSpace §1.2 | yes, at this head | yes | `Cadlag.isClosedEmbedding_ofContinuous`: `C(ℝ≥0, E)` closed in `D`; declared in its `Suggested.lean` |
| 7.1 | LevyProcesses §5.2 | yes, on main | yes | `levyGenerator`, dimension one, the same truncation `1{|y| ≤ 1}`; the comparison case of constant coefficients |
| 10.1 | SkorokhodSpace §2.10 | yes, at this head | yes | martingale approximations for `E` any metric space, sequences with `limsup_n` |
| 10.1 | SkorokhodSpace §3.5 | yes, at this head | yes | `J(X_n) → 0` in law iff the limit has continuous paths |
| Layer 7 Dependencies | SkorokhodSpace §§2.9, 2.10 | yes, at this head | yes | used by §7.6; the list lost only StochasticCalculus §10.2 |
| Layer 7 Dependencies | LevyProcesses §§1.4, 5.2 | yes, on main | yes | existence in law of a Lévy process of given triplet (§7.3); the generator (§7.1); both in dimension one |
| Layer 7 Dependencies | StochasticCalculus §§1.2, 2.2, 2.3 | yes, at this head | yes | Wiener measure, Doob's maximal inequality, optional sampling (§7.6) |
| Layer 7 Dependencies | PDE §§1.4, 2.3 | yes, on main | yes | Morrey's inequality; Calderón–Zygmund `Lᵖ` bounds (§7.6) |
| Layer 10 Dependencies | StochasticCalculus §§2.2, 2.3 | yes, at this head | yes | Doob's inequality and optional sampling (§10.3); the list lost only §10.2 |
| Layer 10 Dependencies | SkorokhodSpace §§2.1, 2.10, 3.3, 3.5, 4.2 | yes, at this head | yes | mapping theorem, martingale approximations, composition with clocks, continuous limits, Donsker in `D` |
| overview | SkorokhodSpace, StochasticCalculus §10.2, LevyProcesses | yes | yes | the sentence on §10.2 now agrees with §6.9 |
| supplier contracts | StochasticCalculus §§1.2, 2.2, 2.3, 2.4, 10.2 | yes, at this head | yes | §10.2 named as not consumed |

The sections 1.1, 1.4, 2.1, 2.4, 3.1, 7.2, 11.1 and 11.7, which the change also touches, cite no other roadmap; 7.5 now cites none in its needs line.

- Previous points checked at this head: 8 (1 finding, 4 small corrections, 3 format notes); 6 repaired, 1 partly, 1 not (form).
- Library and roadmap declarations opened: `tvDist_pow_le_of_isSmallSet` and `isVUniformlyErgodicOn_of_drift` in `TauCetiRoadmap/FiniteGibbsPointProcesses/Suggested.lean` on main; `shift`, `stop`, `concat_stop_shift`, `isClosedEmbedding_ofContinuous`, `measurable_eval₂` in `TauCetiRoadmap/SkorokhodSpace/Suggested.lean` at this head.
- The 24 Lean names counted in the README: each occurs in backticks, and each "In `Suggested.lean`" line stands in the section its declaration's docstring names (§§1.1, 1.4, 2.1, 3.1, 4.2, 6.1, 6.3, 6.5, 6.7, 7.1, 7.2, 11.7, 12.1).
- The dependency check printed `depcheck: 39 roadmaps, 125 edges, 0 problem(s)`; no upward or cyclic line.
- Elaboration of `TauCetiRoadmap/MarkovProcesses/Suggested.lean`: 8 `sorry` warnings, nothing else.
- Seeded sample: none of its fifteen sections lies in a changed passage; nothing rechecked.
- Pull-request text read against the head: one sentence out of date (C02); the rest agrees. Changes outside the four folders of the pull request: none.
- Venues checked in Crossref's records for the `Scope:` line: 9 (EK, Kolokoltsov, Stroock, [HM], [BLMZ12], [BLMZ15], [BRZ], [DGM20], [DGM21]).

Overlap check: read FiniteGibbsPointProcesses, StochasticCalculus, SkorokhodSpace (the three the change bears on; LevyProcesses, PositiveSelfSimilarMarkovProcesses, LevyItoDecomposition as in the previous review); Doeblin's and Harris's bounds for a given invariant law: FiniteGibbsPointProcesses §§7.2–7.3, with existence, uniqueness, uniform constants and continuous time in §12.1 here; the diffusion martingale problem: StochasticCalculus §10.2, identified with §6.1 by §6.9 here.

Source independence: changed passages only: 3 passages (the comparison paragraph of §12.1, the Harris locator, the docstring's list) compared with 1 source, [HM], through the previous review's reading of it, none shared; largest share EK, about 110 of about 176 locators, not readable; no layer added, removed or reordered, so the contents were not compared again.

Research link: §7.6 is Stroock's 1975 well-posedness theorem for Lévy generators; Layers 11–12 are what Benaïm, Le Borgne, Malrieu and Zitt (2012, 2015), Bierkens, Roberts and Zitt (2019) and Durmus, Guillin and Monmarché (2020, 2021) prove or start from, with Hairer and Mattingly (2011); rests on the README's references and the papers read.

Scope: mainstream mathematics — Ethier–Kurtz (Wiley, 1986), Davis (Chapman & Hall, 1993, not verified), Stroock (Z. Wahrsch. Verw. Gebiete 32, 1975), Hairer–Mattingly (Progress in Probability 63, Birkhäuser, 2011), Bierkens–Roberts–Zitt (Ann. Appl. Probab. 29, 2019); venues read in Crossref's records; none of the cited authors is the pull request's author.

## Not verifiable

- Ethier and Kurtz, *Markov Processes*, and Davis, *Markov Models and Optimization*: no legal copy, as in the previous review; no changed passage adds a locator into either.
- [HM] was not opened again: the locator added to §12.1 is the one the previous review read there, and FiniteGibbsPointProcesses §7.3 on main gives the same theorem and assumption numbers.
- Davis's publisher and year: not found in Crossref's records under the DOI tried; taken from the README.

Automatic checks set aside as false positives: the scan for TeX-only subscripts flagged 22 places (for instance in §§2.2, 4.3, 4.6, 6.9, 7.5, 7.6, 11.4); each lies inside an inline code span that runs over a line end, where `_{…}` is ASCII inside code as the house style asks.

## Source issues

- none

## For the human reviewers

- Not tested: the source with the largest share of locators, Ethier–Kurtz (about 110 of 176), and Davis could not be read; wording and arrangement were compared with the README's own locators only.
- Licence: the section "Prior formalization" of `TauCetiRoadmap/MarkovProcesses/README.md` says Layers 1–4 follow the layers of S. Armstrong's MarkovProcess (Apache-2.0) and that M. Cipollina's MCMC proves §12.1; the Lean file was not compared with either repository.
