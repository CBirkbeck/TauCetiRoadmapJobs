# Review of GL2AutomorphicRepresentationsAndTransfer (pull request #4856 at 6844336)

**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `49e29ba`, with the pull request's title and description read against this head. The change repairs the one small correction of the previous review: the two sentences that named the Hilbert sign prescription by a name no pinned library declares now give its Tau Ceti name, and the Tau Ceti supplier contract lists the declaration with a statement that agrees with it at the pin. The description's paragraph on this roadmap describes the folder's change as it now stands. No finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

The previous report (of `49e29ba`) had no finding. Its one small correction:

- C01 — repaired: the ramification realization of R17.1 and the GlobalQuadraticForms contract now write "GlobalQuadraticForms §4.4 `TauCeti.NumberField.QuadraticForm.exists_pair_hilbertSymbol_eq_ite`", and the "From Tau Ceti" contract lists that declaration with its module.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| "From Tau Ceti" entry for `exists_pair_hilbertSymbol_eq_ite` (S finite places, T real places, `#S + #T` even ⇒ a, b ∈ K× with symbol −1 on S and T, 1 at every other finite and real place) | the declaration at the pin; K=ℚ: S={3}, T={∞}; S=T=∅; S={3}, T=∅ | pin: hypothesis `Even (S.card + T.card)`, conclusion `if v ∈ S then -1 else 1` and `if w ∈ T then -1 else 1`; (−1,−3): ∞ −1, 3 `(−1/3)`=−1, 2 `(−1)^(1·0)`=+1; a=b=1 all +1; odd case excluded | the entry states the declaration, hypothesis and conclusion; module and namespace as written | none |
| Ramification realization (R17.1), seeded sample | F=ℚ, `S_f`={3}, `S_∞`={∞}; `S_f`={2,3}; `S_f`=`S_∞`=∅ | nonsplit places of (−1,−3): {3,∞}, count 2; of (−1,3): 3 −1, 2 `(−1)^(1·1)`=−1, ∞ +1, count 2; empty set: M₂(ℚ), count 0 | iff holds on the instances; the cited declaration gives exactly the prescription the sentence uses | none |
| GlobalQuadraticForms contract sentence ("supplies prescribed Hilbert signs") | the supplier on `main` | its Layer 4 states the pair prescription with the same parity hypothesis and names the same declaration; its label list resolves "4.4" to it | the citation and the name agree | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `49e29ba`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R17.1, Ramification realization | GlobalQuadraticForms §4.4 | yes, on `main`: the label list of that README resolves 4.4 to the pair prescription of its Layer 4 | yes: a, b with symbol −1 exactly on an even set of finite and real places | name changed to the pinned declaration |
| R17.1, Ramification realization | QuadraticFormInvariants Layer 2 | yes, on `main`: quaternion algebras and the splitting criterion | yes: symbol −1 iff the local algebra is division | untouched part of the changed sentence |
| Supplier contracts, From Tau Ceti | GlobalQuadraticForms §4.4 | yes | yes: the entry's statement is that item's statement | new entry |
| Supplier contracts, From roadmaps | GlobalQuadraticForms §4.4 | yes | yes: prescribed Hilbert signs | name changed |
| Supplier contracts, From Tau Ceti (uses) | R17.1, R17.3.10–R17.3.11 of this roadmap | yes: the realization paragraph of Layer R17.1 and both *Needs:* lines | yes: each names the declaration | internal |

- Change since `49e29ba`: 8 insertions and 2 deletions in the README, in three places; no heading, statement, Check or Lean declaration changed. Against `main` the folder has 149 insertions, 11 deletions, 7 headings added, none removed.
- Pull-request text: the title and the full description (read in its present form, beyond the quoted part) against this head. The paragraph on this roadmap names the seven new units, the pin `f98bd9c`, the strong-multiplicity-one module and its statement, the sign-prescription declaration in the Tau Ceti contract, in R17.1 and in the GlobalQuadraticForms contract, and three formulas set in code spans: each agrees with the folder's change. Counted at this head: 51 READMEs and 7 Lean files in 51 folders, as the description says; the five other folders changed since `49e29ba` change no gap declaration and add no unit, so the totals of the title stand.
- Source locators checked against the text: 0; the changed passages carry none. Of the seeded sample only "Ramification realization" lies in a changed passage; it rests on a library declaration, checked above.
- Library declarations opened: 1, `TauCeti.NumberField.QuadraticForm.exists_pair_hilbertSymbol_eq_ite` in `TauCeti/NumberTheory/QuadraticForm/Global/SignPrescription.lean` at the pin `f98bd9c`. The old name occurs nowhere in this README now.
- Cross-roadmap citations resolved: the rows above. The mechanical resolution still lists AlgebraicModularFormsAndSerreWeights R15.2 and R15.3, in untouched text that earlier reviews resolved (that roadmap keeps R15.1–R15.5 as names of its Layers 1–5).
- Record: 13 layers at the merge base, none removed, retitled or added.
- Dependency check: `depcheck: 36 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GL2AutomorphicRepresentationsAndTransfer/Suggested.lean` gives 19 `sorry` warnings and nothing else. Automatic checks: all passed at this head (one note about `import Mathlib`, never a finding).

Overlap check: read AutomorphicLFunctionsAndLocalFactors, EndoscopicTransferAndUnitaryTraceComparison and AutomorphicFormsOnReductiveGroups; shared objects as in the previous review: the GL₂ Kirillov model (AL.2.2 owns the construction, R16.2.15 cites it), the standard ε-factors (owner AL.2.1.5, consumed by R17.4.18), rationality fields and exact descent (owner AutomorphicFormsOnReductiveGroups §5.7, cited by R17.3.13), the global Weil group (owner this roadmap, R17.5.0, consumed by EndoscopicTransferAndUnitaryTraceComparison). No open pull request conflicts with this one in this folder's files, drops an id this README cites, or adds one of this folder's new ids.

Source independence: changed passages only; the changed text is a declaration name and a contract entry stating a library theorem, so 0 passages were compared with 0 sources; largest share langlands80, 24 of 202 citations on Source lines; arrangement not compared, since no layer is added, removed or reordered; bh06 and ip23 not read.

Research link: the roadmap builds the local and global GL₂ theory behind Jacquet–Langlands (1970), Langlands (1980) and Rohrlich–Tunnell (1997); the new R17.3.13 states Waldspurger's (1985) rational models, which HodgeClassesForJacquetLanglands uses after Ichino–Prasanna (2023). Rests on the README overview and wal85 §§I.1–I.2, II.1.

## Not verifiable

- [bh06] §9.10, (9.10.3), p. 68, and §9.11, p. 69, cited by R16.2.14: no legal open copy of the monograph; untouched by this change.
- [ip23] §3.2, p. 19, cited by R17.3.13: not read; the citation is unchanged.
- The description's sentences about the other 50 folders were read against those folders only for the file counts and for what the five folders changed since `49e29ba` do to the totals; each folder has its own review.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- none
