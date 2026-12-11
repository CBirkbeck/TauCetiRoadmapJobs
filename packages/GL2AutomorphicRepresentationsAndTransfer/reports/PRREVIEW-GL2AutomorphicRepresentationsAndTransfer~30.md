# Review of GL2AutomorphicRepresentationsAndTransfer (pull request #4856 at cd43131)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `1b8ac42`, with the pull request's title and description read against this head. Both small corrections of the previous review are repaired: the Conventions and the supplier contract `From Tau Ceti` now describe the pinned strong multiplicity one theorem as it is (fixed level and weight, no assumption on the nebentypus), and the description states this roadmap's contract update. No finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

The previous report had no finding (R); its two small corrections are accounted for here.

- C01 — repaired: "compares newforms at a fixed level and weight outside a finite set, with no assumption on the nebentypus"; Conventions: "`eq_of_forall_notMem_eigenvalue_eq` fixes the level". Both agree with the declaration at the pin.
- C02 — repaired: the description now says "the Tau Ceti supplier contract names the pinned commit `f98bd9c` and the module … `StrongMultiplicityOne.Nebentypus` … Three formulas are set in code spans; no existing target or Check changes what it states."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Supplier contract `From Tau Ceti`, bullet on `HeckeRing.GL2.Newform.eq_of_forall_notMem_eigenvalue_eq` (changed) | the signature at the pin; the manifest revision | binders `{f g : Newform N k} {S : Finset ℕ}` and one hypothesis: equal eigenvalues at n coprime to N outside S; no `f.χ = g.χ`; manifest `f98bd9c3` | the bullet states the theorem as pinned; "does not compare adelic classes at arbitrary levels" holds (one `N` for both) | none |
| Conventions sentence "fixes the level" (changed) | same declaration; the module's cross-level theorem | `f g : Newform N k` share `N` and `k`; the separate `level_eq_and_coe_eq_of_forall_notMem_qExpansion_coeff_eq` handles levels `N`, `M` | true of the named theorem | none |
| R16.4.4 Hecke-data comparison, whose *Needs:* line cites the theorem (statement unchanged) | N=1, k=12; its Check "at fixed weight and nebentypus" | N=1: only Δ, so f=g; the pinned module derives χ_f=χ_g from the same coefficient hypothesis (`χ_eq_of_forall_notMem_qExpansion_coeff_eq`), so the Check's extra assumption is harmless | Check stays true as a weaker statement | none |

The rows of the previous review for untouched statements stand as in that review, of `1b8ac42`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (changed line) | ModularForms Layer 4 | yes, on main: "Layer 4: primitive associates" | yes (bad-prime eigenproperties of newforms) | the citation itself is unchanged by this change |

- Source locators checked against the text: 0; the change touches no source citation and none of the 13 targets of the seeded sample lies in a changed passage.
- Library declarations opened at the pin: `HeckeRing.GL2.Newform.eq_of_forall_notMem_eigenvalue_eq`, `χ_eq_of_forall_notMem_qExpansion_coeff_eq` and `level_eq_and_coe_eq_of_forall_notMem_qExpansion_coeff_eq`, all in `TauCeti/NumberTheory/ModularForms/Newforms/StrongMultiplicityOne/Nebentypus.lean`.
- Cross-roadmap citations resolved: 1 (table above). Overlap facts: no id cited here is dropped or defined only by an open revision; this pull request drops no id of this roadmap. The two leads on AlgebraicModularFormsAndSerreWeights R15.2 and R15.3 lie in untouched text that earlier reviews passed.
- Record: against main the folder differs by the seven added units, one extended Dependencies line, the consumer, contract and reference entries for them, three code-span changes, the Conventions sentence and the contract's commit label and bullet; `Suggested.lean` is identical to main's; no layer removed, retitled or added.
- Dependency check: `depcheck: 28 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GL2AutomorphicRepresentationsAndTransfer/Suggested.lean` gives 19 `sorry` warnings and nothing else.
- Automatic checks: all passed at this head. Changes of the pull request outside this folder against main: 47 READMEs and seven Lean files, each in one of the pull request's own roadmap folders; nothing outside `TauCetiRoadmap/`.
- Pull-request text: title and quoted description read against this head. The paragraph on this roadmap agrees with the folder's change (seven units, list entries, commit `f98bd9c`, module path, the theorem as pinned, three code spans, no Lean change); "README files (48) and seven Lean files" recomputed as 48 and 7.

Overlap check: read AutomorphicLFunctionsAndLocalFactors, EndoscopicTransferAndUnitaryTraceComparison and AutomorphicFormsOnReductiveGroups; shared objects as in the previous review: the GL₂ Kirillov model (AL.2.2 owns the construction, R16.2.15 cites it), the rationality field and GL₂ exact descent (owner AutomorphicFormsOnReductiveGroups §5.7, cited by R17.3.13), the standard ε-factors (owner AL.2.1.5, consumed by R17.4.18).

Source independence: changed passages only; the 6 changed lines describe a library declaration and compare with no source (0 passages, 0 sources); largest share langlands80, 24 of 202 citations on Source lines; arrangement not compared, since no layer is added, removed or reordered; bh06 and ip23 not read.

Research link: the roadmap builds the local and global GL₂ theory behind Jacquet–Langlands (1970), Langlands (1980) and Rohrlich–Tunnell (1997); the new R17.3.13 states Waldspurger's (1985) rational models, which HodgeClassesForJacquetLanglands uses after Ichino–Prasanna (2023). Rests on the README overview and wal85 §§I.1–I.2, II.1.

## Not verifiable

- [bh06] §9.10, (9.10.3), p. 68, and §9.11, p. 69, cited by R16.2.14: no legal open copy of the monograph; untouched by this change.
- [ip23] §3.2, p. 19, cited by R17.3.13: not read; the citation is unchanged.
- The description's totals "96 declared supplier gaps", "82 new units in 23 supplier roadmaps" and "26 consumer roadmaps": not recomputed exactly, since the table of new units lies after the cut of the quoted description; a count of added headings (92 in 27 READMEs, this roadmap's seven among them) is compatible with them.

## Source issues

- none

## For the human reviewers

- none
