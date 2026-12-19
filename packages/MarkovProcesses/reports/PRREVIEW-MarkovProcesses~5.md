# Review of MarkovProcesses (pull request #6683 at 8489aa8)
**Verdict:** accepted

**Summary.** Accepted: no finding. The Lean file now states the strong Markov property of §4.3 in its path form and the convergence theorem of §4.2, so the README's first headline is covered and the docstring's list of statements not made is accurate; both new statements elaborate, agree with the README's statements and survive the degenerate cases tried. No small correction; one format note (the import of another roadmap's module) is carried over, not blocking. Left for a human: Ethier–Kurtz and Davis could not be read, and the Lean file was not compared with the two prior Lean libraries.

## N01 — `Suggested.lean` imports another roadmap's module

Line 5 imports `TauCetiRoadmap.SkorokhodSpace.Suggested` for the topology of `Cadlag E`, which the pinned Tau Ceti lacks; the docstring says so. Every path-space statement, the two new ones included (`Cadlag.shift`, `Cadlag E →ᵇ ℝ`), is stated against a carrier outside the pins.

## Previous findings

- C01 — repaired: `strongMarkov_fellerProcess` states the path form at a stopping time of `coordFiltration.rightCont`, on `{τ < ⊤}`; the docstring lists §4.3 under "Stated here" and §4.3 of the README names it.
- C02 — repaired: `tendsto_fellerProcess` states §4.2 on one `E`; the entry of the docstring now reads "the convergence theorems of §§8.1–8.4 and Layer 10".
- N01 — not repaired: the import of the SkorokhodSpace module stands (N01 above).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `strongMarkov_fellerProcess` (§4.3, new) | `τ ≡ ⊤`; `τ ≡ 0`; `τ ≡ s`; conditioning σ-algebra | `τ ≡ ⊤`: both sides `0`. `τ ≡ 0`: `E_x[G | F_{0+}] = E_x[G]`, Blumenthal. `τ ≡ s`: Markov property for `F_{s+}`. `hτ.measurableSpace ≤ m` by `IsStoppingTime.measurableSpace_le`, so the conditional expectation is not the junk `0` | true; equals README's path form with bounded Borel `G` | none |
| `strongMarkov_fellerProcess`, junk values | `(τ ω).untopD 0` on `{τ = ⊤}` | the indicator of `{τ < ⊤}` multiplies both sides, so the default `0` is never read | no junk value enters | none |
| `tendsto_fellerProcess` (§4.2, new) | `S n = T`, `ν n = ν₀`, `P n ≠ Q` a priori; `E = ∅`; the supremum | constant case needs `P n x = Q x`: finite-dimensional laws fixed by `IsMarkovFamily` and `hPS` on `C₀(E)`, evaluations generate the Borel sets (`E` separable). `E = ∅`: no `ProbabilityMeasure E`. `⨆` over `Iic t₀`: nonempty, bounded by `2‖f‖` | true; README's "uniformly on bounded intervals" is the real supremum | none |
| `tendsto_fellerProcess`, generality against README | README: any Markov process `X_n` of `T_n` with paths in `D`, `X_n(0) → ν` in law | law of `X_n` is `(ν n).bind (P n)`, `P n` from `exists_fellerProcess`; `IsFellerSemigroup` includes conservativeness, so `P n` exists. `hS`, `hT` follow from `hP`, `hPS`, `hQ`, `hQT`; kept as in the source | same statement on canonical laws | none |
| docstring, list of statements not made (changed) | §§4.2, 4.3, 6.6, 8.1–8.4, Layer 10 | §4.2, §4.3 now under "Stated here"; §6.6 "nothing is lacking", `Cadlag.stop` exists; the reason for §§8.1–8.4, Layer 10 names other probability spaces and state spaces, which those sections have | accurate | none |

The rows of the previous review, of `09cbac8`, stand for the statements this change does not touch.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | SkorokhodSpace §2.6 | yes, at this head | yes | convergence from finite-dimensional laws; folder unchanged since `09cbac8` |
| 4.2 | SkorokhodSpace §2.9 | yes, at this head | yes | test functions and the one-point compactification |
| 4.2 | SkorokhodSpace §2.10 | yes, at this head | yes | compactness through martingale approximations |
| 4.3 | SkorokhodSpace §1.4 | yes, at this head | yes | evaluations generate the Borel σ-algebra; joint measurability `Cadlag.measurable_eval₂` |
| 4.3 | SkorokhodSpace §1.5 | yes, at this head | yes | `Cadlag.shift`, with a real body in its Lean file |

- Previous points checked at this head: 3 (2 small corrections, 1 format note); 2 repaired, 1 not (form).
- Declarations opened: `Cadlag.shift`, `Cadlag.stop`, `Cadlag.measurable_eval₂` in `TauCetiRoadmap/SkorokhodSpace/Suggested.lean` at this head; `MeasureTheory.Filtration.rightCont` (`Mathlib/Probability/Process/Filtration.lean`: the infimum over `j > i` where `i` is a right limit point) and `MeasureTheory.IsStoppingTime.measurableSpace_le` (`Mathlib/Probability/Process/Stopping.lean`, `τ : Ω → WithTop ι`) at the pin.
- Elaboration of `TauCetiRoadmap/MarkovProcesses/Suggested.lean`: 10 `sorry` warnings, nothing else. `#check @tendsto_fellerProcess` and `#check @strongMarkov_fellerProcess`: every binder of the source text is in the elaborated type, none lost. One-tactic probe (`simp`, `rfl`, `infer_instance`) on both new theorems: neither closes.
- The dependency check printed `depcheck: 50 roadmaps, 172 edges, 0 problem(s)`; no upward or cyclic line. The section check printed `sections: 0 finding(s)`.
- Seeded sample: of its fifteen sections only §4.3 lies in a changed passage; the change adds the Lean name and no locator (the docstring repeats the README's EK, Theorem 4.2.7, p. 169, not readable). Nothing else rechecked.
- Pull-request text read against the head: agrees ("`Suggested.lean` states a selection of the headline theorems"; the StochasticCalculus paragraph is unaffected by the completed needs line of its §10.2). Changes outside the four folders of the pull request: none.
- `metadata.toml` now has `core = true`: the roadmap builds probability theory (Markov processes, martingale problems), which is core.

Overlap check: read SkorokhodSpace, StochasticCalculus (the two the change bears on; LevyProcesses, PositiveSelfSimilarMarkovProcesses, LevyItoDecomposition, FiniteGibbsPointProcesses as in the earlier reviews); the path space, its shift and its Borel structure: SkorokhodSpace §§1.4–1.5, cited; the strong Markov property of Feller processes and their convergence: §§4.2–4.3 here, no other owner; the diffusion martingale problem: StochasticCalculus §10.2, as before.

Source independence: changed passages only: 3 passages (the two new docstrings, the docstring's list) compared with the README's own statements of §§4.2–4.3, no source text readable for them, none shared with [HM]; largest share EK, about 110 of about 176 locators, not readable; no layer added, removed or reordered, so the contents were not compared again.

Research link: §7.6 is Stroock's 1975 well-posedness theorem for Lévy generators; Layers 11–12 are what Benaïm, Le Borgne, Malrieu and Zitt (2012, 2015), Bierkens, Roberts and Zitt (2019) and Durmus, Guillin and Monmarché (2020, 2021) prove or start from, with Hairer and Mattingly (2011); rests on the README's references and the papers read.

Scope: mainstream mathematics — Ethier–Kurtz (Wiley, 1986), Davis (Chapman & Hall, 1993, not verified), Stroock (Z. Wahrsch. Verw. Gebiete 32, 1975), Hairer–Mattingly (Progress in Probability 63, Birkhäuser, 2011), Bierkens–Roberts–Zitt (Ann. Appl. Probab. 29, 2019); venues read in Crossref's records; none of the cited authors is the pull request's author.

## Not verifiable

- Ethier and Kurtz, *Markov Processes*, and Davis, *Markov Models and Optimization*: no legal copy, as in the earlier reviews; the two new docstrings repeat the README's locators (EK, Theorems 4.2.5 and 4.2.7, pp. 167 and 169), which were not read.

Automatic checks set aside as false positives: the scan for TeX-only subscripts flagged 22 places (for instance in §§2.2, 4.3, 4.6, 6.9, 7.5, 7.6, 11.4); each lies inside an inline code span that runs over a line end, where `_{…}` is ASCII inside code as the house style asks.

## Source issues

- none

## For the human reviewers

- Not tested: the source with the largest share of locators, Ethier–Kurtz (about 110 of 176), and Davis could not be read; wording and arrangement were compared with the README's own locators only.
- Licence: the section "Prior formalization" of `TauCetiRoadmap/MarkovProcesses/README.md` says Layers 1–4 follow the layers of S. Armstrong's MarkovProcess (Apache-2.0) and that M. Cipollina's MCMC proves §12.1; the Lean file was not compared with either repository.
