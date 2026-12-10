# Review of GL2AutomorphicRepresentationsAndTransfer (pull request #4856 at 1b8ac42)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `1d53fcf`, with the pull request's title and description read against this head. The change repairs the previous small correction: the supplier contract `From Tau Ceti` now names the pinned commit `f98bd9c` and the module that holds the strong multiplicity one theorem there, and every module and declaration that contract names exists at the pin. No finding; two small corrections (the bullet still describes that theorem with a hypothesis it no longer has at the pin, and the description does not state this roadmap's contract update) and no format note; nothing is left for a human to decide.

## C01 — The contract bullet says the pinned strong multiplicity one theorem compares newforms "at a fixed level, weight and nebentypus", but at `f98bd9c` it assumes nothing about the nebentypus

A reader of the supplier contract `From Tau Ceti` (README lines 3505–3507) would supply an equality of characters that the declaration does not take, and R16.4.4, whose *Needs:* line (line 888) names the theorem, would carry a hypothesis nobody needs. At the commit the paragraph named before this change, `HeckeRing.GL2.Newform.eq_of_forall_notMem_eigenvalue_eq` took `hχ : f.χ = g.χ`; in `TauCeti/NumberTheory/ModularForms/Newforms/StrongMultiplicityOne/Nebentypus.lean` at the pin it takes only `{f g : Newform N k}`, a finite set `S` and agreement of the eigenvalues at the indices coprime to `N` outside `S`, and its docstring says that no assumption is made on the nebentypus (the module proves the equality of characters from the same hypothesis). The bullet's sentence is still true as a weaker statement, so no stated result is affected.

The smallest change, now that the paragraph is dated at the pin: "compares newforms at a fixed level and weight outside a finite set, with no assumption on the nebentypus". The Conventions sentence "`eq_of_forall_notMem_eigenvalue_eq` fixes level/character" (line 50) would then read "fixes the level".

## C02 — The description does not state that this roadmap's Tau Ceti supplier contract was updated to the pinned commit

The description lists what the pull request changes in a supplier besides the new units: "The other changes to suppliers are entries added to their own lists (what a layer depends on, which roadmaps use it, what the roadmap owns), reference-list entries for sources the new units cite, …". In this roadmap the pull request also changes two existing lines of the supplier contract `From Tau Ceti` against `main`: the commit label `2fd255d9` becomes `f98bd9c`, and the module of the strong multiplicity one theorem becomes `TauCeti.NumberTheory.ModularForms.Newforms.StrongMultiplicityOne.Nebentypus`. It also puts three formulas into code spans (`π_alg=Π⊗|det|_f^{−(k−2)/2}` in R16.6 and `K₁^{pt}` twice). The description states the same kind of update for QSeriesPartitionsAndMockModularForms and AutomorphicSpectralTheoryPartII, and is silent on this one.

A sentence that would be right, placed after the paragraph on QSeriesPartitionsAndMockModularForms: "In GL2AutomorphicRepresentationsAndTransfer, besides the seven new units, the Tau Ceti supplier contract names the pinned commit `f98bd9c` and the module `TauCeti.NumberTheory.ModularForms.Newforms.StrongMultiplicityOne.Nebentypus`, which holds `HeckeRing.GL2.Newform.eq_of_forall_notMem_eigenvalue_eq` there, and three formulas are set in code spans; no statement changes." The rest of what the description says of this folder holds at this head: the table's row lists the seven added units, the pull request changes 37 README files and four Lean files, none of them this roadmap's, and the 55 new units of the table are in 12 suppliers.

## Previous findings

- C01 — repaired: "At Tau Ceti `f98bd9c`, import the following APIs rather than reproducing them."; the lake manifest pins Tau Ceti at `f98bd9c3`, and all 15 modules the contract names exist there. The repair leaves the bullet's old wording of the theorem (C01 above).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Supplier contract `From Tau Ceti`: commit label and module paths | manifest revision; 15 module paths; 21 declaration names | manifest `f98bd9c3c208…`; 15 of 15 module files present; theorem at `StrongMultiplicityOne/Nebentypus.lean`, namespace `HeckeRing.GL2.Newform`; old single file absent | label and paths right at the pin | none |
| R16.4.4 Hecke-data comparison, which cites `eq_of_forall_notMem_eigenvalue_eq`; statement unchanged | N=1, k=12; two characters mod N with equal good eigenvalues | N=1: only Δ, f=g. `χ(p)=(a(p)²−a(p²))/p^{k−1}` at good p outside S, so χ_f=χ_g on cofinitely many primes, hence on `(ℤ/N)ˣ` by Dirichlet | pinned theorem needs no character hypothesis; the Check "at fixed weight and nebentypus" stays true | C01 (wording of the contract) |

The rows of the previous review for untouched statements stand as in that review, of `1d53fcf`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts, From Tau Ceti | ModularForms Layer 4 | yes, on main: "Layer 4: primitive associates", and the layer table's row "Layer 4, newforms, full eigen-ness, bad-prime coefficients, conductor" | yes | the line is unchanged by this change |

- Source locators checked against the text: 0; the change touches no source citation, and none of the 13 targets of the seeded sample lies in a changed passage.
- Library declarations opened at the pin: `HeckeRing.GL2.Newform.eq_of_forall_notMem_eigenvalue_eq` (`TauCeti/NumberTheory/ModularForms/Newforms/StrongMultiplicityOne/Nebentypus.lean`), `HeckeRing.GL2.Newform` and `EigenformAwayFromLevel` (`Newforms/Newform.lean`), `TauCeti.GlobalNumberFields.Modulus`, `Modulus.support`, `IsCongrOne` (`NumberField/Global/RayClass/Modulus.lean`), `HeckeCosetModule.single` (`HeckeRing/Basic.lean`), `deg` (`HeckeRing/Degree.lean`); the other names of the contract located by search in the modules it gives.
- Cross-roadmap citations resolved: 1 (table above). Overlap facts: no id cited here is dropped or defined only by an open revision; this pull request drops no id of this roadmap.
- Record: against main the folder differs by the seven added units, one extended Dependencies line, three code-span changes and the two contract lines; `Suggested.lean` is identical to main's; no layer removed, retitled or added.
- Dependency check: `depcheck: 34 roadmaps, 169 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GL2AutomorphicRepresentationsAndTransfer/Suggested.lean` gives 19 `sorry` warnings and nothing else.
- Automatic checks: all passed at this head. Changes of the pull request outside this folder: 36 READMEs and four Lean files, each in one of the pull request's own roadmap folders; nothing outside `TauCetiRoadmap/`.
- Pull-request text: title and description read in full against this head; counts recomputed (37 READMEs, 4 Lean files, 55 units in 12 suppliers, 7 in this roadmap); one omission (C02).

Overlap check: read AutomorphicLFunctionsAndLocalFactors, EndoscopicTransferAndUnitaryTraceComparison and AutomorphicFormsOnReductiveGroups; shared objects as in the previous review: the GL₂ Kirillov model (AL.2.2 owns the construction, R16.2.15 cites it), the rationality field and GL₂ exact descent (owner AutomorphicFormsOnReductiveGroups §5.7, cited by R17.3.13), the standard ε-factors (owner AL.2.1.5, consumed by R17.4.18).

Source independence: changed passages only; the 4 changed lines are a commit label and a module path, with no prose to compare with a source (0 passages, 0 sources); largest share langlands80, 24 of 202 citations on Source lines; arrangement not compared, since no layer is added, removed or reordered; bh06 and ip23 not read.

Research link: the roadmap builds the local and global GL₂ theory behind Jacquet–Langlands (1970), Langlands (1980) and Rohrlich–Tunnell (1997); the new R17.3.13 states Waldspurger's (1985) rational models, which HodgeClassesForJacquetLanglands uses after Ichino–Prasanna (2023). Rests on the README overview and wal85 §§I.1–I.2, II.1.

## Not verifiable

- [bh06] §9.10, (9.10.3), p. 68, and §9.11, p. 69, cited by R16.2.14: no legal open copy of the monograph; untouched by this change.
- [ip23] §3.2, p. 19, cited by R17.3.13: not read; the citation is unchanged.

## Source issues

- none

## For the human reviewers

- none
