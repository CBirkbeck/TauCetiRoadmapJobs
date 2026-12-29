# Review of TuringMachines (pull request #10158 at 26a5bb4)
**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 122 lines changed since `8cd5231`; the previous report had no finding, and its four small corrections and its format note are all repaired without a new problem: the changed sentences are true as recomputed, the Mathlib declarations newly named exist at the pin with the types the route needs, and `Suggested.lean` elaborates with `sorry` as its only warning. There is one format note, not blocking. The re-pointed locators (Hartmanis–Stearns, Hopcroft–Ullman, Ben-Amram–Petersen, Radó) still cannot be read legally, and one point is left for a human.

## N01 — The Hopcroft–Ullman locators are now whole chapters

Sections 1.1 and 1.2 and the References cite "Chapters 7 and 12", "Chapter 7" and "Chapter 8" of Hopcroft–Ullman 1979 where a theorem number stood before. A chapter is a safe locator but a coarse one; if the book is at hand, the theorem numbers of the multitape simulation, of its quadratic time bound and of the undecidability of halting would let a reader find each statement directly.

## Questions for the author

- Section 2.1 now cites "Ben-Amram–Petersen 2002, §2, pp. 2–3, for space-related busy beaver functions", and the Conventions call their cell-visiting space function "the published reference". Does §2 of that article define a space function (the number of cells visited by a halting machine), and does it count the cell the head lands on after the halting step? The article is behind a paywall and was not read.

## Previous findings

- none: the previous report (of `8cd5231`) had no finding. Its small corrections and format note, for the record:
- C01 — repaired: "as supporting lemmas for Layer 2, runs from the blank tape satisfy `marks ≤ space ≤ steps`".
- C02 — repaired: the module docstring says the three items "are supporting lemmas for Layer 2 … rather than separate headline theorems", and the Summary's first bullet says the same.
- C03 — repaired: the route goes "from `Nat.Partrec.Code` to `Turing.ToPartrec.Code` (via `Nat.Partrec'.of_part` … and `Turing.ToPartrec.Code.exists_code` …)", then `Turing.PartrecToTM2.tr_eval`; all are on the `*Needs:*` line and in the supplier contracts.
- C04 — repaired: "prepending a finite `(|enc c x| + 1)`-state initialization chain with turnaround state to `U`".
- N01 — repaired: "the `Π⁰₁`-soundness hypothesis is essential"; no binder name remains in the Check.
- Questions of the previous report: the Hartmanis–Stearns number is now Theorem 6, the Hopcroft–Ullman numbers are chapters, Radó is credited for `Σ` and `BB` only with `BB_space` derived from `Σ ≤ BB_space ≤ BB`, and the read-cell convention is attributed to the `bbchallenge` project with Ben-Amram–Petersen as the published comparison.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Summary, 0.1: `marks ≤ space ≤ steps` from the blank tape | `1RZ---`; `A0 ↦ 1RB`, `B0 ↦ 1LZ`; start tape with two marks, halt at step 1 | 1, 1, 1; 2, 2, 2; marked start: marks 3 > space 1, now excluded by "from the blank tape" | true as restated | none |
| Conventions: read cells against visited cells with the landing cell | `1RZ---`; a machine whose halting move returns to a read cell | read 1, visited 2; read = visited | differ by 0 or 1 | none |
| 1.1 route for `exists_stdTM_simulating_partrec` | types at the pin | `of_part : Partrec f → Partrec' f` on `List.Vector ℕ n →. ℕ`; `exists_code : Nat.Partrec' f → ∃ c, ∀ v, c.eval v.val = pure <$> f v`; `tr_eval : eval (TM2.step tr) (init c v) = halt <$> Code.eval c v` | chain composes; every arrow is a pinned declaration | none |
| 1.2 blank-tape reduction, chain length | word of length 3 written on cells 2, 1, 0 moving left | head on cell −1 after 3 states; one more state moves right onto cell 0: 4 = 3 + 1 states | true; agrees with the route of 2.2 | none |
| Summary, 2.2: `BB_space(n, 2)` from `Σ ≤ BB_space ≤ BB` | domination; `f = BB_space(·, 2)` | `f n < Σ(n, 2) ≤ BB_space(n, 2)`; computable `f` would give `f n < f n` for large `n` | true; only the left inequality is used | none |
| `exists_stdTM_simulating_partrec` (Lean, re-wrapped lines) | elaborated type before and after | same term; only line breaks moved | unchanged | none |

The rows for the untouched statements stand as in the previous review, of `8cd5231`.

- Source locators checked against the text: 0 new. The four sources whose locators changed (Hartmanis–Stearns, Hopcroft–Ullman, Ben-Amram–Petersen, Radó) could not be read legally; see `## Not verifiable`.
- Library declarations opened at the pin: `Nat.Partrec'` and `Nat.Partrec'.of_part` (`Mathlib/Computability/PartrecBasis.lean`); `Turing.ToPartrec.Code` and `Turing.ToPartrec.Code.exists_code` (`Mathlib/Computability/TuringMachine/Config.lean`); `Turing.PartrecToTM2.tr_eval` (`Mathlib/Computability/TuringMachine/ToPartrec.lean`). The file names the supplier contracts now list all exist.
- Cross-roadmap citations: no `*Needs:*` line of a changed section cites another roadmap, so there is no table of supplier citations. No change outside the folder; `metadata.toml` has `math.LO` and `core = true`.
- Dependency check: `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Supplier-gap check: passed. No fingerprint changes.
- Elaboration: `Suggested.lean` elaborates with 11 `sorry` warnings and no other; no statement changed (a docstring and three lines re-wrapped, the module docstring reworded); no line exceeds 100 characters.
- The pull request's title and description: read against this head; no sentence is contradicted by the change (the description names the metrics, the symmetry invariance and the Hartmanis–Stearns simulation without the locators that changed).
- Filed text: none found.

Overlap check: read CounterMachinesAndTagSystems, ComputabilityTheory, SatisfiabilityComplexity; nothing shared (CounterMachinesAndTagSystems states no Turing machine and no step-system layer; ComputabilityTheory has oracle programs and no machine model; SatisfiabilityComplexity uses Mathlib's `Turing.FinTM2`).

Source independence: changed passages only: 7 changed passages read, none of them drawn from a source whose text could be read (they re-point locators and name Mathlib declarations), so none shared with the 1 source read before (Yedidia–Aaronson); largest share Hopcroft–Ullman 1979, 5 of 25 locators; its contents were not compared (no legal copy read); no layer added, removed or reordered.

Research link: the headline targets are Radó's non-computability of the Busy Beaver functions (Radó 1962), the universal machine (Turing 1936) and unprovability of Busy Beaver values in set theory (Yedidia–Aaronson 2016); rests on the README's references and on Yedidia–Aaronson §1.3 as read.

Scope: mainstream mathematics — Radó, Bell System Tech. J. 41 (1962); Turing, Proc. London Math. Soc. (2) 42 (1937); Hartmanis–Stearns, Trans. AMS 117 (1965); Yedidia–Aaronson, Complex Systems 25 (2016); venues verified by DOI resolution to the publishers' pages; no cited work is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- Hartmanis–Stearns 1965, Theorem 6 (the one-tape square law): the publisher's page refuses the request; the number was not checked.
- Hopcroft–Ullman 1979, Chapters 7, 8 and 12, and Shannon 1956: books with no legal open copy.
- Ben-Amram–Petersen 2002, §2, pp. 2–3: paywalled; cited by locator only, and that it treats a space function was not checked.
- Radó 1962, §3, pp. 879–882: the DOI resolves to a host in no licence class; not read.
- Turing 1936, §§6–7, pp. 241–246: the publisher's page refuses the request (untouched by this change).
- Yedidia–Aaronson 2016, printed pages 301–304: only the arXiv version was read; the journal's page numbers were not checked (untouched by this change).

## Source issues

- none

## For the human reviewers

- **Not tested.** The source with the largest share of locators is Hopcroft–Ullman 1979 (5 of 25 in `TauCetiRoadmap/TuringMachines/README.md`); no legal copy was read, so wording and arrangement were not compared with it.
