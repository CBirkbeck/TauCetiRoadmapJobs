# Review of ExponentialFormulaAndLabelledStructures (pull request #6060 at b831d87)

**Verdict:** accepted

**Summary.** An incremental re-review of the 65 lines changed since `4610b53`. The only change to the roadmap's own text is in `Suggested.lean`: `egf_add` is now proved and marked as a sanity check of the definition, which settles the first small correction of the previous review; the README is unchanged, and the other two changed files are the generated status and progress files as they stand on `main`. The file elaborates, with `sorry` the only warning. Accepted; one small correction (the description, carried over in part) and no format note, none blocking. Stanley's two volumes remain unread, which is left to the human reviewers.

## C01 — The description says "no new supplier", while 2.4 and `Suggested.lean` now use a Tau Ceti module

The line on this roadmap now reads "§1.2 gains the relabelling lemma; §§1.3, 1.4 (operations and recurrences) and §2.4 (permutations weighted by their cycles) are new; no new supplier". The first half is the text asked for. What it still leaves out: `Suggested.lean` imports `TauCeti.GroupTheory.Perm.OrbitCount.Basic` (line 2), and the section "From Tau Ceti" of the contracts, which on `main` says that nothing is used, now lists `TauCeti.orbitCount` and `Equiv.Perm.orbitCount_eq_card_parts_partition`. A reader who takes "no new supplier" literally does not expect a new library import. A text that would be right: "… are new; no new roadmap supplier; 2.4 uses Tau Ceti's `TauCeti.orbitCount`".

## Previous findings

- C01 (`egf_add` holds by unfolding `egf`) — repaired: "1.3 `egf (a + b) = egf a + egf b`: a sanity check of the definition, proved here", with the proof `ext n; simp [egf, mul_add]`; the module docstring says "each with `sorry` except the sanity check `egf_add`".
- C02 (description silent on the relabelling lemma of 1.2 and on the use of Tau Ceti) — partly repaired: "§1.2 gains the relabelling lemma; §§1.3, 1.4 … and §2.4 … are new; no new supplier"; the Tau Ceti module is still not named (C01 above).

The previous review had no finding (P1 or P2), so none is carried.

No changed section cites another roadmap, on a `*Needs:*` line or elsewhere (the README is unchanged since `4610b53`), so there is no table of supplier citations.

Checked automatically at this head: every automatic check passed, among them the targeted build, the check that every supplier this roadmap names is on main or earlier in the merge order (its output: 66 roadmaps, 232 edges, 0 problems; no UPWARD or CYCLE line), the section check (`sections: 0 finding(s) against ef656da7170b`) and the supplier-gap check. The pull request changes nothing outside this folder, the other roadmap folders it owns and its fingerprint-change record.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.3 `egf_add` (proof added, statement unchanged) | coefficient `n` in general; `n = 0`; `a = b = 0`; `R` the zero ring | `(1/n!)(a(n)+b(n)) = (1/n!)a(n) + (1/n!)b(n)`; `n = 0`: `a(0)+b(0)` both sides; `0 = 0`; trivial in the zero ring. The proof elaborates with no error and no `sorry`. | holds, proved | none |
| Module docstring: "each with `sorry` except the sanity check `egf_add`" | count of declarations | 25 declarations: 5 definitions with real bodies, 20 theorems; 19 `sorry` warnings and one proved theorem | sentence true | none |
| README 1.3, first bullet, which names `egf_add` | README against the Lean statement | `egf (a + b) = egf a + egf b` over a commutative `ℚ`-algebra on both sides | agree | none |

The rows for the untouched statements stand as in the previous review, of `4610b53`.

- Elaboration of `Suggested.lean`: 19 `sorry` warnings and nothing else (20 at `4610b53`; the difference is `egf_add`). No `set_option`, no sorry'd data.
- Library at the pin: the pinned Tau Ceti has no file `TauCeti/Combinatorics/Enumerative/ExponentialFormula.lean` and no declaration `egf_blockProductSum` or `card_finpartition_filter_card_parts`, so no statement of `Suggested.lean` restates a pinned declaration; the import `TauCeti.GroupTheory.Perm.OrbitCount.Basic` resolves.
- Record against the merge base: 3 layers, none removed, retitled or renumbered; no heading or Lean declaration removed. `STATUS.md` and `PROGRESS.md` do not differ from `main`.
- Fingerprint changes: 65 units of this folder; Layer 1, 1.2 and Layer 2 recorded as strengthened (they gain 1.3–1.4, the relabelling lemma, and 2.4), 62 as editorial. The lines the head removes from the README of the merge base are overview, Dependencies, Scope, contracts and References text and one reworded Check; no hypothesis or conclusion of an existing section changes. The record's entries for this folder are read by the check as written.
- `metadata.toml`: `topic = "math.CO"`, `core = true`, unchanged.
- Filed text: none found.

Overlap check: no layer, section or target is added since `4610b53`; the list of the previous review stands (read StirlingLahAndBellNumbers, SymbolicMethodAndCombinatorialClasses, BellPolynomialsAndRiordanArrays, RandomMappingsAndFunctionalGraphs, ExponentialStructuresAndPartitionLattice, SymmetricFunctions; the product of `k` exponential generating functions: this roadmap 1.3; the compositional formula: SymbolicMethodAndCombinatorialClasses §4.5; permutations by number of cycles: StirlingLahAndBellNumbers §3.1; the cycle index of a permutation group: SymmetricFunctions §4.7). No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; the 2 changed passages of prose (the module docstring and the docstring of `egf_add`) describe the file itself and were read beside Flajolet–Sedgewick §II.2, none shared; largest share Wilf, 20 of 42 named locators, text not held here; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: The exponential formula and its permutation form are the labelled-enumeration input of Flajolet and Sedgewick (2009) and Stanley (1999); the cycle-weighted form over a `ℚ`-algebra is what symmetric-function identities such as `∑ hₙ tⁿ = exp ∑ pₙ tⁿ/n` use. Rests on the README's 2.4 and References, and on Flajolet–Sedgewick Chapter II as read.

Scope: mainstream mathematics — the added sections are stated in Flajolet–Sedgewick, Analytic Combinatorics, Cambridge University Press 2009 (imprint read in the text) and cited to Stanley, Enumerative Combinatorics 1–2, Cambridge University Press 2012 and 1999 (volume 2's imprint read in Flajolet–Sedgewick's bibliography; texts not opened). No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Stanley EC2, Propositions 5.1.3, 5.1.7 with (5.7)–(5.8), 5.1.15 with (5.14)–(5.21), Corollaries 5.1.8–5.1.9, Theorem 5.1.11, Proposition 7.7.4, and EC1 Theorem 1.3.3: neither volume is among the texts held here (unchanged text; as in the previous review).
- Wilf, Theorem 3.10.1, p. 87: the text is not held here (unchanged text; as in the previous review).

## Source issues

- none

## For the human reviewers

- **Not tested.** The locators of sections 1.3, 1.4 and 2.4 point to Stanley's EC1 and EC2, which could not be read; the description says the EC2 numbers rest on the Axiom formalization's labels and a colleague's locators.
- **Licence.** The description says the Axiom Math formalization (Apache-2.0) was read to shape the API; the 13 declarations this pull request adds to this folder's `Suggested.lean` were not compared with that repository.
