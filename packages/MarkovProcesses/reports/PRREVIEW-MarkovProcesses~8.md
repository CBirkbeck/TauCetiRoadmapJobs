# Review of MarkovProcesses (pull request #8420 at 7b178a3)
**Verdict:** accepted

**Summary.** Accepted: the updated jump-SDE pointer agrees with its owner's generator and martingale-problem bridge. The 14 changed lines since `672a01f` came from main; this pull request still changes only the sentence pointing to KineticHypocoercivity. There are no findings, no small corrections and one carried format note concerning untouched text; nothing requires a human decision beyond final approval.

## N01 — Untouched text: Suggested.lean, line 5, imports another roadmap's module

`TauCetiRoadmap/MarkovProcesses/Suggested.lean`, line 5, imports `TauCetiRoadmap.SkorokhodSpace.Suggested`. This remains outside the prescribed Mathlib and Tau Ceti import form. It is unchanged from the merge base and belongs to a separate pull request; the targeted build and direct elaboration succeed.

## Previous findings

The previous report had no P1 or P2 findings. Its two nonblocking remarks are accounted for here:

- C01 — repaired: README lines 2533–2535 and 2565 name StochasticDifferentialEquationsWithJumps; the obsolete proposal for a separate jump-SDE roadmap is gone. These changes arrived from main.
- N01 — not repaired: Suggested.lean line 5 still imports `TauCetiRoadmap.SkorokhodSpace.Suggested`; carried above as a format note about untouched text.

## Verified sound

The generator tests use smooth compactly supported functions agreeing with the displayed polynomial near the evaluation point and its jump destination.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Downstream pointer, README 2533–2535: generator identification with §7.1 | One mark of intensity 1; F=1; b=σ=0; x=0; f agrees with x² | SDE generator: 1−0−0=1; Lévy generator: drift 0, integral 1; both 1 | agrees at the truncation boundary | none |
| Same identification, large-jump drift | One mark of intensity 1; F=2; b=σ=0; x=0; f agrees with x | SDE generator: 2−0−2=0; corrected drift −2 plus jump 2=0; uncorrected drift gives 2 | drift correction has the required sign | none |
| Downstream pointer: solution law satisfies §6.1 | b=σ=F=0; X₀=0; compactly supported f equal to 1 near 0 | Lf=0; Dynkin process=1−0=1; conditional expectation=1; initial marginal=δ₀ | constant-path law satisfies the definition | none |

Untouched adversarial rows stand as in the previous review, of `672a01f`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers; Scope and ownership | StochasticDifferentialEquationsWithJumps (roadmap pointer) | yes, on main | yes: §3.3, lines 464–494, and §4.1, lines 545–583 | Its §4.1 consumes MarkovProcesses §§6.1 and 7.1; this pointer adds no supplier edge. |
| Roadmap for a roadmap | KineticHypocoercivity (roadmap pointer) | yes, this pull request | yes: §§2.3, 4.4 and Scope | Abstract and Langevin L² results; PDMP samplers explicitly excluded. |

- Source locators rechecked: 0; no source is added and none of the fifteen seeded targets is changed or made wrong by the update.
- Lean: all 26 declarations were queried with `#check @name` in a scratch copy; the referenced definitions `IsMartingaleSolution` (line 176) and `levyTypeOperator` (line 285) match the bridge. No signature changed; no new library declaration or padding probe was needed.
- Cross-roadmap pointers resolved: 2, as above. The jump-SDE bridge supplies bounded Borel generator images through its §3.3 and adjusts the drift for truncation at 1 in §4.1.
- Merge-base comparison: all 12 layers and every numbered item retained; only the KineticHypocoercivity pointer differs. No change outside the two declared folders; metadata still has `core = true`; no fingerprint transition requires classification.
- Dependency check: `depcheck: 169 roadmaps, 952 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 047e82efcc1f (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: no targeted-build, dependency, section or supplier-gap failure reported. The import-format issue is N01; the TeX scan is addressed below. Targeted build succeeded; direct elaboration and the signature probe exited 0 with ten `sorry` warnings each.
- Pull request text: its description of the MarkovProcesses change as one kinetic-plan pointer remains accurate against the merge base; it need not claim the jump-SDE changes inherited from main. No full downstream-use pass was repeated in this incremental review.
- Filed text: none found.

Overlap check: read StochasticDifferentialEquationsWithJumps, PositiveSelfSimilarMarkovProcesses, SkorokhodSpace, StochasticCalculus, LevyProcesses and LevyItoDecomposition on main, and KineticHypocoercivity at this head. For the changed pointer, jump SDEs and their bridge belong to StochasticDifferentialEquationsWithJumps; the general martingale problem and Lévy-type operator remain MarkovProcesses' objects. The neighbouring scopes retain self-similar clocks, path-space topology, continuous stochastic calculus, Lévy processes and their path decomposition respectively; the kinetic pointer names KineticHypocoercivity's L² results.

Source independence: changed passages only: 3 edited passages checked against StochasticDifferentialEquationsWithJumps, 0 external sources; no copied source passage or reused source material introduced. Largest locator share remains EK as recorded previously; no layer changed, so the arrangement comparison was not repeated.

Research link: the README's layers follow the generator, semigroup and martingale-problem theory of Ethier–Kurtz (1986) and Stroock (1975); Layers 11–12 are the PDMP ergodicity results of Benaïm–Le Borgne–Malrieu–Zitt (2012, 2015), Bierkens–Roberts–Zitt (2019) and Durmus–Guillin–Monmarché (2020, 2021); rests on the README's statement of purpose and references.

Scope: mainstream mathematics — the change adds no section, target or source; headline sources as the README's references give them, not verified again here: Ethier–Kurtz (Wiley, 1986), Davis (Chapman & Hall, 1993), Stroock (Z. Wahrsch. Verw. Gebiete 32, 1975), Bierkens–Roberts–Zitt (Ann. Appl. Probab. 29, 2019); no cited author is the pull request's author.

## Not verifiable

- None within this incremental review; external source locators and unchanged theorem truth were not re-reviewed. The unavailable worker signature extraction was replaced by a successful local probe.

Automatic checks set aside as false positives: the TeX-syntax scan's 22 hits are inside inline code spans crossing line breaks, including the finite-dimensional-law formula at README lines 361–362; the flagged spans were inspected.

## Source issues

- none

## For the human reviewers

- none
