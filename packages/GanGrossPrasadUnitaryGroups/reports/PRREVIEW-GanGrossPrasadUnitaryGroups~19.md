# Review of GanGrossPrasadUnitaryGroups (pull request #4856 at 6844336)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `be62bee` (0 lines), so this round read the pull request's title and description against this head. Every sentence they contain about this roadmap agrees with the head, and every supplier section they name exists at this head. No finding. Accepted, with one small correction (22 inherited supplier contracts stay declared) and one format note, both carried over and neither blocking; one point is left for the human reviewers.

## C01 — Twenty-two supplier contracts of this roadmap stay as declared gaps

The pull request turns twelve of the roadmap's 34 gap declarations into citations and leaves 22 as they are on `main`, each a "must provide" paragraph in the supplier contracts (for example local-categories, local-bernstein, enhanced-packets, automorphic-spectrum, tempered-local-regularity, which now says what AL.3.3.11 covers and what is left). They are inherited, so they do not block. The repair is the same as for the twelve: state each in its supplier as a new section at the end of the layer whose subject it is, and cite it; or state it here when it is special to this roadmap.

## N01 — 215 locators still end with a line number of a private text extraction

For example "harris, Proposition 2.1 and proof, pp. 5–8; harris line 230–250" in §2.7. A reader holding the paper cannot use the line number; the theorem and printed page are enough.

## Previous findings

- The report on `be62bee` had no finding (no R-numbered remark), so there is none to account for.
- Its C01 (declared gaps) — not repaired: 22 "must provide" paragraphs remain at this head. Written again as C01.
- Its N01 (extraction line numbers) — not repaired: 215 remain. Written again as N01.
- The earlier question on the residue-characteristic hypotheses behind bp-arch Proposition 4.8.1(i) stands as asked; §3.11a is unchanged.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.7a (named in the description's table of new units): some η>0 with ∫_H Ξ_G Ξ_H \|h\|^η dh < ∞ | E a field, H=U(1); split, H=GL₁(F)⊂GL₂(F), R the defining character | U(1): compact, Ξ≡1, integral = vol(H) for every η. Split: Ξ_G(diag(a,1)) ≍ \|a\|^(−1/2)(1+\|log\|a\|\|) for \|a\|≥1, so the integral converges iff η<1/2 | True as stated ("there is η"); "every η" would be false at η=1/2 | none |
| §2.7a tail bound ∫_(\|h\|>T) Ξ_GΞ_H ≤ I_η T^(−η) | same split case, T≥1 | Tail ≍ T^(−1/2)·log T; on \|h\|>T the integrand is ≤ T^(−η)·Ξ_GΞ_H\|h\|^η, giving I_η T^(−η) | Agree | none |
| §3.11a split clause (description: "bound by one and independence of the unramified twist") | U(W)=GL₂(F), M the torus, τ⊗λ=χ₁⊗χ₂ unitary | χ₁×χ₂ reduces only when χ₁χ₂⁻¹=abs^(±1), never for unitary characters; so I_λ irreducible, dimension 1 for every λ | Agree | none |
| Description: "twelve contracts become citations … Its other 22 contracts stay declared" | "must provide" paragraphs and gap labels at merge base and head | 34 at merge base, 22 at head; the twelve labels that leave are exactly the twelve the description lists | Agree | none |
| Description: closing sentence of §2.7 | the sentence at head | "…and the unitary Ξ-integrability used by QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups"; "G8" occurs 0 times in the README | Agree | none |
| Description: contract tempered-local-regularity "gains one sentence" | the paragraph at head | Ends with a sentence saying AL.3.3.11 gives regularity of standard and pair factors on Re(s)>0, and the contract is for base-change temperedness and the adjoint factor at s=1 | Agree | none |
| Description: SmoothRepresentationsOfLocalGroupsPartII cited for the first time; table row "§2.7a, §3.11a" | roadmap names and headings, merge base against head | 1 roadmap name new (that one), 0 dropped; headings added: 2.7a, 3.11a and the contract heading for that roadmap; 0 removed | Agree | none |
| Description: conflict with #4352 on the downstream-consumers entry | the entry in the diff against `main` | Old line: "…moment-map geometry, upper-semicontinuity or full induced-component positivity"; new line lists §§2.7a, 3.11a, 5.1a, 6.2 and drops "upper-semicontinuity" | Agree | none |

The rows for the roadmap's statements stand as in the previous review, of `be62bee`: the folder did not change. No section changed, so there is no table of supplier citations of changed sections.

- Source locators checked against the text: 0 new (no changed passage; the seeded sample falls in untouched text that earlier rounds read).
- Library declarations opened: 0; `Suggested.lean` declares nothing and did not change.
- Cross-roadmap citations resolved at this head, from the description's sentences on this roadmap: AutomorphicFormsOnReductiveGroups §§2.11, 2.23, 2.24; AutomorphicLFunctionsAndLocalFactors AL.3.1.1, AL.3.1.4, AL.3.3.11, AL.3.8.3; AutomorphicSpectralTheory §§0.52, 2.26, 2.27; SmoothRepresentationsOfLocalGroups SR.5.4, SR.5.5; SmoothRepresentationsOfLocalGroupsPartII §3.7; TwistedAutomorphicDescents §1.4; and QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups §7.5 names this roadmap's §3.11a. All 15 found, with the titles the description gives.
- Automatic checks: the worker's run at this head passed all of them; the bare `import Mathlib` is a note about form only. `lake env lean` on `Suggested.lean`: exit 0, no diagnostic. Dependency check: `depcheck: 36 roadmaps, 157 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Revision record: against the merge base 0 headings removed, 3 added; no layer removed, retitled or added; 0 Lean declarations changed. The head merges with `main` without conflict, and the pull request changes no file outside `TauCetiRoadmap/`.
- Pull request text: the title and the whole description were read; the eight passages that concern this roadmap (the §2.7 sentence, the twelve citations, the contract kept with a sentence, the table row, the sources note, the first-time supplier, the consumer's §7.5, the conflict with #4352) agree with the head. The description has no generated summary block.
- Overlap check: read TwistedAutomorphicDescents, AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactorsPartII; nothing shared. #4352 conflicts on the downstream-consumers entry, and the description states the conflict and its resolution; #5417 merges cleanly; no cited id is dropped. Of the ids this pull request adds that another open pull request adds too, this README cites SmoothRepresentationsOfLocalGroups §SR.5.4 (also added by #5277): the second to merge renumbers its addition and its citations.
- Source independence: changed passages only; 0 passages compared (the folder did not change), none shared; largest share ggp, about 54 of 236 locators, not recounted. Arrangement not compared: no layer added, removed or reordered.
- Research link: §§2.7a and 3.11a are Beuzart-Plessis's Ξ-integrability lemma (2015, Lemma 6.5.1) and induction invariance of Bessel multiplicities (2012, Prop. 15.2.1; 2015, Cor. 7.6.1), with Rodier's germ–Whittaker theorem; the roadmap plans the unitary GGP programme (GGP 2009; AGRS 2007; Harris 2012; BPLZZ 2019; BPCZ 2020). Rests on README sources and texts read.

## Not verifiable

- Rodier's paper and Mœglin–Waldspurger's paper, which bp-arch cites for Proposition 4.8.1(i), are not in the manifest and were not read; the README cites bp-arch only.
- xue-bessel is waived; it was not read.

Automatic checks set aside as false positives: a rerun of the checks with this roadmap alone named reported edits to existing lines in the pull request's other roadmap folders as changes outside the folder; those folders are the pull request's own and each has its own review.

## Source issues

- none

## For the human reviewers

- **Not tested.** `TauCetiRoadmap/GanGrossPrasadUnitaryGroups/Suggested.lean` states no declaration, so the build tests no mathematics of this roadmap (unchanged by this pull request).
