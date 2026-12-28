# Review of GL2ModularityLiftingPartII (pull request #9641 at d39f527)
**Verdict:** accepted

**Summary.** Accepted: the two-line repair correctly confines the newform comparison to classical forms, and the title and description match the change. No blocking finding remains; one inherited small correction and one inherited format note belong in a separate revision. No additional human decision is identified beyond final approval.

## C01 — Untouched text: README.md retains 16 inherited supplier gaps

The supplier contracts still leave prerequisites unspecified, including `gap:minimal-torsion-bad-hecke` in §6.3, line 946, and `gap:rational-minimal-conditions` in §7.1, line 1060, of `TauCetiRoadmap/GL2ModularityLiftingPartII/README.md`. All 16 distinct gap tokens already occur at the merge base; this pull request introduces none. In a separate pull request, state each missing result in its supplier and cite it, or state it here when specific to this roadmap.

## N01 — Untouched text: README.md retains source-extraction line numbers

In `TauCetiRoadmap/GL2ModularityLiftingPartII/README.md`, §6.3, line 938, “cg18 line 1755” accompanies the usable §3.8 locator. Omit extraction-line locators in a separate revision, retaining the source's own theorem or section numbers.

## Previous findings

The previous report had no P1/P2 findings.

- C01 — repaired: README line 1259 and the description now say “The classical forms these declarations compare”; §6.3 still treats the torsion case using Katz forms.
- C02 — not repaired: the same 16 inherited supplier gaps remain; carried as C01 for a separate revision.
- N01 — not repaired: extraction-line locators remain, including §6.3, line 938; carried as N01 for a separate revision.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Line 1259: normalized classical forms are nonzero | Zero function versus a form with first q-coefficient 1 | Zero: q-expansion coefficient 0; normalization: coefficient 1; equality would force 0 = 1 in ℂ | Normalization excludes zero independently of the eigenform predicate | Qualification repaired |
| Line 1259: the comparison is restricted to classical forms | Characteristic p Katz eigenspace versus complex Newform carrier, p = 3 | 3·1 = 0 in k; 3·1 = 3 ≠ 0 in ℂ; no unital k→ℂ map | The torsion case cannot be identified with the classical carrier | Qualification repaired |

The adversarial rows for untouched statements stand as in the previous review of `2878e09`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| From Tau Ceti, line 1259 | No cross-roadmap citation changed | — | — | Library declarations and internal §§6.3, 6.4, 7.1 only |

- Sources: CG18 Theorem 1.4, Corollary 1.5, §3.8 final paragraph and §3.9.2 closing rank argument opened; no seeded target changed, and §6.3's affected classical/torsion distinction was checked.
- Pin evidence: `TauCeti/NumberTheory/ModularForms/Eigenform.lean:65,72`; `TauCeti/NumberTheory/ModularForms/Newforms/Newform.lean:89,109`; `TauCeti/NumberTheory/ModularForms/Newforms/StrongMultiplicityOne/Basic.lean:159`; `Mathlib/NumberTheory/ModularForms/QExpansion.lean:530`.
- Lean: Suggested.lean elaborates with only its two expected sorry warnings; nine supplied elaborated signatures read, with no changed binder or statement. A separate Lean probe proves that first q-coefficient 1 excludes the zero function and checks the three relevant library signatures.
- Change audit: one paragraph altered; all nine layers and all headings retained; no outside-folder changes; `core = true`; zero fingerprint transitions.
- Automatic checks: every worker check passed, including the targeted build and supplier-gap check; 16 inherited gaps, zero new gaps. Independent dependency and section output appears below; no failure set aside.
- Pull-request text: both paragraph edits are described accurately; the library's added nonzero conjunct was verified in its [default-branch Eigenform module](https://github.com/TauCetiProject/TauCeti/blob/main/TauCeti/NumberTheory/ModularForms/Eigenform.lean). No target, supplier, layer or Lean declaration is added or removed.
- Filed text: none found.

Dependency check output:

```text
depcheck: 179 roadmaps, 1082 edges, 0 problem(s)
```

Section check output:

```text
sections: 0 finding(s) against 306eb6b1d0aa (CYCLE, UNRESOLVED and HELD block)
```

Overlap check: the audit at `2878e09` of SerreWeightAndLevelOptimisation, AutomorphyLiftingBeyondTaylorWiles, CompletedCohomologyAndLocalGlobalCompatibility, GL2ModularityLifting, AlgebraicModularFormsAndSerreWeights and GSp4NonregularModularityLifting stands. The repair introduces no object or supplier: classical newforms and uniqueness remain library imports; Katz forms and their classical comparison remain with AlgebraicModularFormsAndSerreWeights. The reported other open change, #6810, still merges cleanly.

Source independence: changed passages only: one paragraph compared with three pinned Tau Ceti modules and CG18 §3.8/§3.9.2; no copied prose beyond mathematical expressions and declaration names. The unchanged locator inventory has CG18 largest, 72 of 74 parenthesized source-key citations. No layer was added, removed or reordered; the prior arrangement check stands.

Research link: The README Summary and CG18 Theorem 1.4, Corollary 1.5 and §3.8 connect the changed classical uniqueness interface to Calegari–Geraghty's (2018) minimal weight-one R = T and modularity lifting. The Katz torsion and conditional Bianchi targets remain unchanged.

Scope: mainstream mathematics — CG18, Inventiones Mathematicae 211 (2018), 297–433, carries the headline targets. Journal and DOI 10.1007/s00222-017-0749-x were read on the cached author copy's first page, whose printed pages start at 297. CG20, Duke Math. J. 169 (2020), was confirmed by DOI 10.1215/00127094-2019-0044. The change is a correction and adds no target.

## Not verifiable

- CG22 remains settled as uncertified; no changed claim requires it. CG18 locators were checked by theorem and section; printed page numbers were not inferred from extraction page indices.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
