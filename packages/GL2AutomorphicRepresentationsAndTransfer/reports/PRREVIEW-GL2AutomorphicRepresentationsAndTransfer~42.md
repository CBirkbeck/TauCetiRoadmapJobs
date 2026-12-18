# Review of GL2AutomorphicRepresentationsAndTransfer (pull request #4856 at 07d4593)

**Verdict:** accepted

**Summary.** An incremental re-review of the 44 lines changed since `05a3627`. All of them come from merging `main`: one *Needs:* line of R17.1.5, which now cites GlobalQuadraticForms §4.1, item 3 for the Hilbert-sign prescription for a pair, and the generated progress and status files. The cited item exists, states exactly what the ramification realization uses, and its declaration is at the Tau Ceti pin. No finding and no small correction; two format notes, not blocking. Nothing is left for a human to decide.

## N01 — The *Needs:* line of R16.6.4 repeats an id

"AlgebraicModularFormsAndSerreWeights §6.2 (§6.2, classical eigenforms of weight at least two)" (line 1078) gives the id twice; "§6.2 (classical eigenforms of weight at least two)" says the same.

## N02 — R17.1.5 names two places in GlobalQuadraticForms for one input

The *Needs:* line of R17.1.5 (line 1370) cites GlobalQuadraticForms §4.1, item 3, while the proof route above it (line 1353), the layer's Dependencies paragraph (line 1380), the Tau Ceti contract (line 3539) and the roadmap contract (line 3740) say §4.4. Both resolve, since the supplier's section map sends citations of 4.4 for the pair prescription to its 4.1, item 3; saying "§4.1, item 3" in those places too would spare a reader the lookup. Offered, not required.

## Previous findings

The previous report (of `05a3627`) had no finding and no small correction. Its format note:

- N01 — not repaired: the line is unchanged, "AlgebraicModularFormsAndSerreWeights §6.2 (§6.2, classical eigenforms of weight at least two)" (line 1078); written again above as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| R17.1.5 *Needs:* (changed): pair sign prescription from GlobalQuadraticForms §4.1, item 3 | hypotheses of item 3 against the route of R17.1.5 | item 3: `S` finite places, `T` real places, `#S+#T` even, some `a,b` with symbol −1 exactly on `S∪T`; route: `S_∞` real, `|S_f|+|S_∞|` even, `(a,b)_v=−1` exactly on S | identical hypotheses and conclusion | none |
| Ramification realization (sampled; uses the changed citation) | ℚ: `S={3,∞}`, `a=−1,b=−3`; `S={2,∞}`, `a=b=−1`; `S={3}` | `(−1,−3)`: ∞ −1; at 3 `(−1/3)=−1`; at 2 `ε(−1)ε(−3)=1·0`, so +1; product 1. `(−1,−1)`: −1 at 2, ∞ only. `{3}`: size 1, odd, excluded by the product formula | iff holds in both directions on these | none |
| Ramification realization, complex place | `F=ℚ(i)`, `S_∞` = the complex place | symbol over ℂ is 1, every quaternion algebra splits there; the README requires `S_∞` real | hypothesis needed and present | none |
| `existsQuaternionRamification_iff` against the pinned declaration | binders of `exists_pair_hilbertSymbol_eq_ite` | `S : Finset (HeightOneSpectrum (𝓞 K))`, `T : Finset {w // w.IsReal}`, `Even (S.card + T.card)`; conclusion `if v ∈ S then -1 else 1`, likewise on T | matches item 3 and the README's use | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `05a3627`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R17.1.5 | GlobalQuadraticForms §4.1, item 3 | yes, `### 4.1`, item 3, bullet "Sign prescription for a pair" | yes: `a,b` with symbol −1 exactly on S and T, `#S+#T` even | names `TauCeti.NumberField.QuadraticForm.exists_pair_hilbertSymbol_eq_ite`, present at the pin in `TauCeti/NumberTheory/QuadraticForm/Global/SignPrescription.lean` |
| R17.1.5 | PadicLocalLanglandsForGL2Qp §6.9 | yes, `### 6.9` | item unchanged since the previous review | earlier in the merge order |
| R17.1.5 | QuadraticFormInvariants Layers 2, 5–6D | yes, Layers 2, 5, 6 | yes: quaternion algebras, splitting criterion, local invariants; item unchanged | on main |
| R17.1.5 | ClassFieldTheory Layer 10 | yes, "global carriers, the Brauer sequence, and the sum of local invariants" | yes: injectivity of the localisation of Brauer classes; item unchanged | on main |
| R17.1.5 | SemisimpleAlgebras Layer 6 (cited as RepresentationTheory/SemisimpleAlgebras, Layer 6) | yes, "the Brauer group and splitting fields" | yes: the division representative of a class; item unchanged | on main |

- Change since `05a3627`: one README line (the *Needs:* line of R17.1.5) and the generated `PROGRESS.md` and `STATUS.md`; the folder at this head differs from `main` only in the README, by the same 153 insertions and 16 deletions as before, so all 44 lines are `main`'s own text merged in. No heading, target, Check, source line or Lean declaration changed; 13 layers at the merge base, none removed, retitled or added.
- Source locators checked against the text: 1. [cdn23] §4.1.2 and equation (4.6) are on the printed page 38 of the Forum of Mathematics, Pi text (cdn23 lines 1610–1615), as the Source line of R17.1.5 says; that text supports the algebra `D₀` and the exchange of invariants, not the changed citation.
- Library declarations opened: 1, `exists_pair_hilbertSymbol_eq_ite` in `TauCeti/NumberTheory/QuadraticForm/Global/SignPrescription.lean` at the pin.
- Cross-roadmap citations resolved: the 5 rows above. The one lead of the citation search (AlgebraicModularFormsAndSerreWeights R15.x in R17.6.14, untouched) resolves by that roadmap's sentence mapping R15.1–R15.5 to its Layers 1–5.
- Signatures: `gl2Integral` shows no `[TopologicalSpace L]` or `[IsNonarchimedeanLocalField L]` binder; its type and body mention neither, and the theorems about it carry both. Unchanged since the previous review.
- Pull-request text, read in its present form: the paragraph on this roadmap (seven new units, the Tau Ceti contract, the Hilbert-sign declaration "that GlobalQuadraticForms §4.4 resolves to", AnalyticNumberTheoryPartI §2.3a) agrees with the folder's diff against `main`; the unit row matches the 7 added headings. The description is written for a later head of the pull request than the one reviewed; the folder is identical at both. Counted: 51 READMEs at both heads; 13 Lean files at this head and 14, as the description says, at the later one.
- Dependency check: `depcheck: 41 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GL2AutomorphicRepresentationsAndTransfer/Suggested.lean` gives `sorry` warnings only; the file is unchanged. Automatic checks: all passed at this head (one note about `import Mathlib`, never a finding). The head merges cleanly with `main`.

Overlap check: read AutomorphicLFunctionsAndLocalFactors, EndoscopicTransferAndUnitaryTraceComparison and AutomorphicFormsOnReductiveGroups; shared objects as in the previous review: the GL₂ Kirillov model (AL.2.2 owns the construction, R16.2.15 cites it), the standard ε-factors (owner AL.2.1.5, consumed by R17.4.18), rationality fields and exact descent (owner AutomorphicFormsOnReductiveGroups §5.7, cited by R16.4.5 and R17.3.13), the global Weil group (owner this roadmap, R17.5.0, consumed by EndoscopicTransferAndUnitaryTraceComparison). One other open pull request changes this folder and merges cleanly with this one; none drops an id this README cites or adds one of this folder's new ids.

Source independence: changed passages only; the changed line names a section of another roadmap, so 0 passages were compared with 0 sources; largest share langlands80, 24 of 202 citations on Source lines; arrangement not compared, since no layer is added, removed or reordered; bh06 and ip23 not read.

Research link: the roadmap builds the local and global GL₂ theory behind Jacquet–Langlands (1970), Langlands (1980) and Rohrlich–Tunnell (1997); the new R17.3.13 states Waldspurger's (1985) rational models, which HodgeClassesForJacquetLanglands uses after Ichino–Prasanna (2023). Rests on the README overview and wal85 §§I.1–I.2, II.1.

Scope: mainstream mathematics — Jacquet–Langlands, Springer LNM 114 (1970), and Rohrlich–Tunnell, Pacific J. Math. 181 no. 3 (1997), both read from the texts' own title pages; Langlands, Annals of Mathematics Studies 96 (1980), and Tunnell, Bull. AMS 5 (1981), as the README gives them. No cited work is the pull request author's.

## Not verifiable

- [bh06] §9.10, (9.10.3), p. 68, and §9.11, p. 69, cited by R16.2.14: no legal open copy of the monograph; untouched by this change.
- [ip23] §3.2, p. 19, cited by R17.3.13: not read; the citation is unchanged.
- [prr23] Theorem 1.33, on the Source line of R17.1.5: not read in this round; the line is unchanged.
- The sampled targets other than "Ramification realization" lie outside the changed passages and were not read again.
- The description's sentences about the other 50 folders were read only for the file counts; each folder has its own review.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- none
