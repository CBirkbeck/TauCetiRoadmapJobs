# Review of GL2ModularityLiftingPartII (pull request #9641 at 2878e09)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `306eb6b`. I checked the revised supplier paragraph against the pinned definitions, its use in §§6.3, 6.4 and 7.1, the previous review, the source locators and the automatic checks. Accepted with no blocking findings, two small corrections and one format note; the inherited gaps and locator notation belong in a separate revision. No additional human decision is identified beyond final approval.

## C01 — Specify that the sentence concerns the classical forms compared in §§6.3, 6.4 and 7.1

The sentence “The forms compared in §§6.3, 6.4 and 7.1 are newforms” in `TauCetiRoadmap/GL2ModularityLiftingPartII/README.md`, line 1259, can be read as covering the torsion argument too. Section 6.3, lines 934–942, instead uses Katz forms over k when the generic fibre vanishes; CG18 §3.8, final paragraph, makes the same distinction. The surrounding paragraph already restricts these library declarations to classical uniqueness, so this is an ambiguity in the reference, not a change needed to a theorem. Write “The classical forms these declarations compare in §§6.3, 6.4 and 7.1 are newforms”. Apply the same qualification to the matching sentence in the pull-request description. The previous C01 is not repaired; it remains nonblocking.

## C02 — Untouched text: README.md, the Needs lines and Exact supplier contracts retain 16 inherited supplier gaps

The existing contracts still leave work unspecified in their suppliers, for example `gap:minimal-torsion-bad-hecke` in §6.3, line 946, and `gap:rational-minimal-conditions` in §7.1, line 1060, of `TauCetiRoadmap/GL2ModularityLiftingPartII/README.md`. All 16 distinct gap tokens occur at the merge base; none is introduced here. In a separate pull request, state each missing result at the end of the appropriate supplier layer and cite it, or state it here if it is special to this roadmap. The previous C02 is not repaired and concerns untouched text.

## N01 — Untouched text: README.md retains source-extraction line numbers

In `TauCetiRoadmap/GL2ModularityLiftingPartII/README.md`, for example §6.3, line 938, “cg18 line 1755” accompanies the source's own §3.8 locator. A published-copy reader cannot use the extraction number; retain the source's section/theorem locator and omit the extraction number in a separate revision. The previous N01 is not repaired and remains a format note.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Line 1259: the predicate supplies good-index eigen-equations | f = 0, every nonzero N and integer k | T_n(0) = 0; a_n·0 = 0, including a_n = 0 and 1 | Lean proves the zero case; existence follows directly from the pinned definition | none |
| Line 1259: the description survives the nonzero conjunct | P(f) versus f ≠ 0 ∧ P(f) | At f = 0: old predicate true, new predicate false; both imply P(f) | Same stated implication under both definitions | none |
| Line 1259: normalization excludes zero | a₁(f) = 1 and f = 0 | a₁(0) = 0; normalization demands 0 = 1 in ℂ | Lean derives f ≠ 0 from normalization alone | none |
| Line 1259: newform uniqueness at good primes | f = g at fixed N,k; every prime ℓ ∤ N | χ(f) = χ(f), a_ℓ(f) − a_ℓ(f) = 0; conclusion f − f = 0 | Pinned theorem has precisely these carriers and hypotheses; corrected file exists | none |
| Line 1259: classical versus torsion use | §6.3 with T = k[ε]/ε² | For dual basis u,v, εu = 0 and εv = u; annihilator of ε has dimension 1, whole dual dimension 2 | Torsion eigenspace is over k, outside the complex Newform carrier | C01 |
| §6.4: generic rank comparison used by the paragraph | H = Tʳ; generic point with residue field E | H⊗E = Eʳ has dimension r; dimension 1 forces r = 1; zero generic fibre gives 0 for every r | Generic-fibre hypothesis retained; no complex comparison in the purely torsion case | none |
| §7.1: weight-one classical realization | Arithmetic Frobenius diag(2,3) | Trace = 5, determinant = 6; inverse gives 5/6 and 1/6 | Matches coefficient and nebentypus clauses of the unchanged Lean headline | none |
| §7.1: twisting preserves finite image | Image orders a,b | Product group has ab elements; twisted image has at most ab elements | No dependence on admitting the zero cusp form | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| From Tau Ceti, line 1259 | No cross-roadmap citation added or changed | — | — | Three library declarations and internal §§6.3, 6.4, 7.1 only |

- Previous review: zero P1/P2 findings; C01, C02 and N01 independently checked above, all unrepaired; the head is unchanged.
- Sources: four locators opened in CG18—Theorem 1.4, Corollary 1.5, §3.8 final paragraph, and Theorem 3.30 with the closing rank argument of §3.9.2; the 15 seeded targets lie outside changed or affected statements.
- Pin evidence: `TauCeti/NumberTheory/ModularForms/Eigenform.lean:65,72`; `TauCeti/NumberTheory/ModularForms/Newforms/Newform.lean:91,109`; `TauCeti/NumberTheory/ModularForms/Newforms/StrongMultiplicityOne/Basic.lean:159`; `Mathlib/NumberTheory/ModularForms/QExpansion.lean:530`.
- Lean: `lake env lean` on Suggested.lean succeeds with only the two expected sorry warnings; a separate probe proves the zero-form case and normalization-implies-nonzero, and checks the three relevant elaborated signatures. No lost binder in the changed interface; no Lean declaration changes.
- Change audit: all nine layers and every heading retained; one paragraph changed; no file outside the folder; `core = true`; no section fingerprint transition.
- Automatic checks: all worker checks passed, including the targeted build and supplier-gap check; 16 inherited gaps and zero new gaps. Independent dependency and section output appears below; no failure is set aside.
- Pull-request text: both described edits match the diff; the strengthened default-branch predicate was also read in [Tau Ceti's Eigenform module](https://github.com/TauCetiProject/TauCeti/blob/main/TauCeti/NumberTheory/ModularForms/Eigenform.lean). The wording qualification is C01.
- Filed text: none found.

Dependency check output:

```text
depcheck: 166 roadmaps, 996 edges, 0 problem(s)
```

Section check output:

```text
sections: 0 finding(s) against 306eb6b1d0aa (CYCLE, UNRESOLVED and HELD block)
```

Overlap check: read SerreWeightAndLevelOptimisation, AutomorphyLiftingBeyondTaylorWiles, CompletedCohomologyAndLocalGlobalCompatibility, GL2ModularityLifting, AlgebraicModularFormsAndSerreWeights and GSp4NonregularModularityLifting. Classical newforms and their uniqueness belong to Tau Ceti and ModularForms; geometric Katz forms and their classical comparison belong to AlgebraicModularFormsAndSerreWeights; this change imports those objects and adds no owner. The five listed #6810 supplier copies were compared with main; its GL2ModularityLiftingPartII README contains the merge-base text verbatim, so this paragraph has no conflicting edit there.

Headline interface affected by the change: §7.1, `minimal_weight_one_modularity`, concludes with the actual `HeckeRing.GL2.Newform N 1`, with `[NeZero N]`, its q-expansion and its nebentypus. Sections 6.3 and 6.4 retain their integral Katz/type statements; the module docstring identifies the unavailable arithmetic carriers for their R = T headlines. The predicate description changes no hypothesis or conclusion of these targets.

Source independence: changed passages only: one paragraph compared with the three pinned Tau Ceti modules and CG18 §3.8/§3.9.2; no copied prose beyond mathematical expressions and declaration names. CG18 has the largest share: 72 of 74 parenthesized citations beginning with a source key. No layer is added, removed or reordered, so arrangement was not re-reviewed.

Research link: The README Summary and CG18 Theorem 1.4, Corollary 1.5 and §3.8 connect the changed classical uniqueness interface to Calegari–Geraghty's (2018) minimal weight-one R = T and modularity lifting. The Katz torsion and conditional Bianchi targets remain unchanged.

Scope: mainstream mathematics — CG18, Inventiones Mathematicae 211 (2018), 297–433, carries the headline targets. Journal and DOI 10.1007/s00222-017-0749-x were read on the cached author copy's first page, whose printed pages start at 297. CG20, Duke Math. J. 169 (2020), was confirmed by DOI 10.1215/00127094-2019-0044. The change is a correction and adds no target.

## Not verifiable

- CG22 remains settled as uncertified; no changed claim relies on checking it. The cached CG18 copy does not display the journal's printed page numbers, so source locators were verified by theorem and section, not by converting PDF page indices.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
