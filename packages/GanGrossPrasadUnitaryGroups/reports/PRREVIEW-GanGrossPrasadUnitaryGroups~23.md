# Review of GanGrossPrasadUnitaryGroups (pull request #4856 at 05a3627)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder did not change since `94f6fb5` (0 lines), and this round read the pull request's title and description against the head. Every sentence of the description about this roadmap agrees with the head and with the README at the merge base. No finding, no small correction and no format note; two earlier questions for the author stand, and one point is left for the human reviewers.

## Questions for the author

- In the third comparison of §3.8 the equal-rank criterion is written with conj((ψ₀)_C), while the signature formula of the same section has ψ_C. Is the conjugation there intended (xue-real Proposition 3.6, p. 1019)? The extraction of xue-real loses overbars, so the character in that proposition could not be read. The passage is untouched by this pull request.
- The question of an earlier review on the residue-characteristic hypotheses behind bp-arch Proposition 4.8.1(i) stands as asked; §3.11a did not change.

## Previous findings

- none: the previous review, of `94f6fb5`, had no finding, small correction or format note to account for.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.7a Check, GL₂(F)⊃GL₁(F), F nonarchimedean (cited by the description's list of new units) | Macdonald's formula at diag(ϖ^(−m),1), q=2 | Ξ_G=q^(−m/2)(1+m(q−1)/(q+1)); m=1: 2^(−1/2)·4/3≈0.943; weighted sum Σ_m q^(m(η−1/2))(1+m/3): finite iff η<1/2; η=1/2: terms 1+m/3, divergent | Agrees with the Check ("finite exactly for η<1/2") | none |
| Same, F=ℂ, usual absolute value | normalized absolute value is \|t\|² | Ξ_G≈\|t\|^(−1)(1+log\|t\|); ∫_(\|t\|≥1)\|t\|^(η−1)(1+log\|t\|)d^×t finite iff η<1 | Agrees with the Check | none |
| §2.7 non-example (its closing sentence is the one the description quotes) | GL₂×GL₁, both trivial | integrand 1 on F^×; ∫_(F^×)d^×t=Σ_(m∈ℤ)vol(O^×)=∞ | Divergent, as stated; temperedness needed | none |
| Description: "all 34 contracts become citations" | distinct gap slugs in the README at the merge base and at the head | merge base: 34 distinct slugs; head: 0 gap tokens, 0 "must provide" lines | True | none |
| Description: "new units of nine suppliers" | suppliers whose units this pull request adds and this README cites | ReductiveGroupsPartII (RG2.0a.4), SmoothRepresentationsOfLocalGroups (SR.3.5, 4.6, 5.4, 5.5), AutomorphicFormsOnReductiveGroups (2.11, 2.23, 2.24, 4.8), AutomorphicSpectralTheory (0.52, 2.26, 2.27), its Part II (0.11, 5.8), EndoscopicTransfer… (8 units), Metaplectic… (3.46, 3.47), AdelicAlgebraicGroups (2.9), AutomorphicLFunctions… : 9 | True | none |
| Description: sections of AutomorphicSpectralTheoryPartII named | head, supplier contract | README: §§2.15a, 3.1, 3.3–3.4, 3.8–3.10 and §§0.5, 0.11, 4.3, 5.3, 5.8; all twelve are headings or bold labels of that roadmap at this head | Same list | none |
| Description: §2.7 closing sentence | merge base against head | merge base: "the unitary portion of the microlocal G8 obligation"; head: "the unitary Ξ-integrability used by QuantitativeOrbitMethod…"; the consumer's README on main has no "G8" | True | none |
| Description: "51 README files and twelve Lean files" | files changed against the base | 63 files: 51 `README.md`, 12 `Suggested.lean`, in 51 roadmap folders; none elsewhere | True | none |

The rows for the statements of the roadmap stand as in the previous review, of `94f6fb5`: the diff changes no statement. No changed section cites another roadmap, so there is no table of supplier citations this round.

- Source locators checked against the text: 0 new; the folder is unchanged, and the seeded sample falls in no changed passage.
- Library declarations opened: 0; `Suggested.lean` declares nothing and did not change.
- Cross-roadmap citations resolved at this head: the twelve sections of AutomorphicSpectralTheoryPartII, SmoothRepresentationsOfLocalGroupsPartII §3.7 (on main, unchanged by this pull request) and the headings of the new units listed in the table.
- Pull request text: title and the quoted description read against the head. The paragraph on this roadmap, the sentence on §2.7, the sentence on the consumer's orthogonal-multiplicity-one contract and the file count agree with the head. The new §§2.7a and 3.11a, the first citation of SmoothRepresentationsOfLocalGroupsPartII and the order with the pull request that renames "moment map" are stated in the description's later lists.
- Automatic checks: the worker's run at this head passed all of them; the bare `import Mathlib` is a note about form only. `lake env lean` on `Suggested.lean`: exit 0, no diagnostic. Dependency check: `depcheck: 30 roadmaps, 131 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Revision record: against the merge base no layer or item is removed or retitled; six headings added (§2.7a, §3.11a and four contract subsections); nothing changed in the folder since `94f6fb5`. Outside the fifty-one roadmap folders of this pull request, nothing changes against the base.

Overlap check: read TwistedAutomorphicDescents, AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactorsPartII; nothing shared. The pull request that renames "moment map" conflicts on this README's downstream-consumers entry, and the description states the order (the second to merge keeps both changes); the one marking core roadmaps merges cleanly; no cited id is dropped. AutomorphicLFunctionsAndLocalFactors §AL.3.9.7 and SmoothRepresentationsOfLocalGroups §SR.5.4 (cited here) are each added by another open pull request too: the second to merge renumbers its addition and its citations.

- Downstream use: not rerun (incremental re-review); the export of §7.4 is untouched.

Source independence: changed passages only; 0 passages compared, since the folder has no changed passage; largest share ggp, about 54 of 236 locators, not recounted. Arrangement not compared: no layer added, removed or reordered.

Research link: the roadmap plans the unitary Gan–Gross–Prasad programme: the local conjecture (Gan–Gross–Prasad 2009; Aizenbud–Gourevitch–Rallis–Schiffmann 2007; Beuzart-Plessis 2012, 2015; Xue 2023) and the global period formula (Harris 2012; Beuzart-Plessis–Liu–Zhang–Zhu 2019; Beuzart-Plessis–Chaudouard–Zydor 2020). Rests on the README's sources and the texts read.

## Not verifiable

- xue-real Proposition 3.6: the extraction loses overbars, so the conjugation of the additive character could not be read there (the first question above).
- Rodier's and Mœglin–Waldspurger's papers behind bp-arch Proposition 4.8.1(i) are not in the manifest; xue-bessel is waived.
- The description beyond the point where its quotation for this review is cut was not checked sentence by sentence; it was read only to confirm that it names §§2.7a and 3.11a and the new supplier.

Automatic checks set aside as false positives: none of the worker's run. A rerun of the checks that is not told which other roadmap folders belong to this pull request reports each of them as a change outside the folder; they are the pull request's own.

## Source issues

- none

## For the human reviewers

- **Not tested.** `TauCetiRoadmap/GanGrossPrasadUnitaryGroups/Suggested.lean` states no declaration, so the build tests no mathematics of this roadmap (unchanged by this pull request).
