# Review of GanGrossPrasadUnitaryGroups (pull request #4856 at 94f6fb5)

**Verdict:** accepted

**Summary.** An incremental re-review of the 20 lines changed since `4023b84`. The one finding of the previous review is repaired: the dimension-one case of identity (b) in §3.1 now cites NonordinaryCMSpecialValues §1.3 for the Fröhlich–Queyrut value, in the route, the *Needs:* line, the Layer 3 Dependencies and a new contract subsection, and the added deduction ε(1/2,χ,ψ_E)=χ(e)²=1 was recomputed. No finding, no small correction and no format note; two earlier questions for the author stand, and one point is left for the human reviewers.

## Questions for the author

- In the third comparison of §3.8 the equal-rank criterion is written with conj((ψ₀)_C), while the signature formula of the same section has ψ_C. Is the conjugation there intended (xue-real Proposition 3.6, p. 1019)? The extraction of xue-real loses overbars, so the character in that proposition could not be read. The passage is untouched by this pull request.
- The question of an earlier review on the residue-characteristic hypotheses behind bp-arch Proposition 4.8.1(i) stands as asked; §3.11a did not change.

## Previous findings

- R01 — repaired: "the Fröhlich–Queyrut value ε(1/2,χ,ψ_F∘Tr_(E/F))=χ(e) … (NonordinaryCMSpecialValues §1.3), which for ψ_E(x)=ψ_F(Tr_(E/F)(ex)) gives ε(1/2,χ,ψ_E)=χ(e)²=1 by the change-of-character law"; also in the *Needs:* line of §3.1, the Layer 3 Dependencies and a contract subsection. No new problem introduced.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.1 (b), dimension one, added deduction | χ trivial on F^×, e of trace zero, ψ_E=ψ_F(Tr(e·)) | (3.29) at s=1/2: ε(χ,ψ_E)=χ(e)\|e\|⁰·ε(χ,ψ_F∘Tr)=χ(e)·χ(e)=χ(e²); e²=−N(e)∈F^×, so 1 | True | none |
| Same, E/F=ℂ/ℝ | χ=(z/z̄)^k, e=−i, ψ_ℝ=e^(2πix): ψ_E=exp(2π(z−z̄)) | supplier value χ(i)=(−1)^k=i^(2\|k\|); χ(−i)·(−1)^k=(−1)^(2k)=1; k=1: (−1)(−1)=1 | True; agrees with the E=ℂ sentence (κ=2k even: factor 1) | none |
| Every ψ_E trivial on F has the form used | ψ_E=ψ_F∘Tr(a·), a∈E^× | trivial on F iff Tr(a)x=0 for all x∈F iff Tr(a)=0 | The deduction covers every ψ_E of the conventions | none |
| NonordinaryCMSpecialValues §1.3 against the contract sentence | hypotheses on both sides | supplier: quadratic field extension of characteristic-zero local fields, ψ_F nontrivial, quasi-character χ trivial on F^×, every trace-zero Δ; Check ℂ/ℝ: (−1)^k | Same hypotheses and conclusion; ℂ/ℝ included | none |
| Fröhlich–Queyrut value against ggp p. 18 | ggp line 657–664 | source: ε(χ,ψ(Tr))=χ(e), then ψ₀=ψ(Tr(e·)) gives χ(e)²=+1 | README route agrees with the source's | none |
| Contract subsection order | head, lines 1596–1616 | the ArtinRepresentations subsection now follows the last AL.3 import instead of splitting them; text word for word as before | No statement changed | none |

The rows for the statements that did not change stand as in the previous review, of `4023b84`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.1 | NonordinaryCMSpecialValues §1.3 | yes (on main; §1.3 identical in this branch) | yes | The local Fröhlich–Queyrut theorem: ε(1/2,χ,ψ_F∘Tr)=χ(Δ) for every trace-zero Δ, ℂ/ℝ included |
| §3.1 | AutomorphicLFunctionsAndLocalFactors AL.1.3.1 | yes | yes | (3.29) ε(s,ω,ψ_β)=\|β\|^(s−1/2)ω(β)ε(s,ω,ψ), nonarchimedean, ℝ and ℂ: the change-of-character law at e∈E^× |
| §3.1 | AutomorphicLFunctionsAndLocalFactors AL.1.4.3, AL.4.2.5 | yes | yes | headings found again; use unchanged |
| §3.1 | ArtinRepresentations §§2.4, 6.3 | yes (on main) | yes | headings found again; use unchanged |
| §3.1 | EndoscopicTransferAndUnitaryTraceComparison §11.5 | yes | yes | heading found again; use unchanged |
| §3.1 | ModularityAndLanglandsExtensions §3.13 | yes | yes | heading found again; use unchanged |

- Source locators checked against the text: 1 again (ggp, proof of Proposition 5.2(2), p. 18, ggp line 656–664); the diff adds no source locator. Of the seeded sample only §3.1 falls in the changed passages; its other locators stand as verified at `4023b84`.
- Library declarations opened: 0; `Suggested.lean` declares nothing and did not change.
- Cross-roadmap citations resolved at this head: the 8 of §3.1 in the table; the Layer 3 Dependencies entry and the contract subsection repeat the first.
- Automatic checks: the worker's run at this head passed all of them; the bare `import Mathlib` is a note about form only. `lake env lean` on `Suggested.lean`: exit 0, no diagnostic. Dependency check: `depcheck: 24 roadmaps, 112 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. NonordinaryCMSpecialValues is on `main` and its README does not name this roadmap.
- Revision record: the change removes and adds no heading other than the new contract subsection "From TauCetiRoadmap.NonordinaryCMSpecialValues"; no layer or item removed or retitled; nothing changed outside the folder since `4023b84`.
- Pull request text: the sentence on this roadmap names "for §3.1 ArtinRepresentations §§2.4, 6.3 and NonordinaryCMSpecialValues §1.3", which is what the head cites.

Overlap check: read TwistedAutomorphicDescents, AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactorsPartII; nothing shared. The Fröhlich–Queyrut theorem is owned by NonordinaryCMSpecialValues §1.3 and is now cited, not restated. The pull request that renames "moment map" conflicts on this README and the two need an order; the one marking core roadmaps merges cleanly; no cited id is dropped. AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4 and AlgebraicModuliForArithmeticGeometry §7.10.3 are each added by another open pull request too: the second to merge renumbers its addition and its citations.

- Downstream use: not rerun (incremental re-review); the export of §7.4 is untouched.

Source independence: changed passages only; 2 passages compared with 1 source (the added clause of §3.1 and the new contract sentence against ggp p. 18), none shared beyond the formulas; largest share ggp, about 54 of 236 locators, not recounted. Arrangement not compared: no layer added, removed or reordered.

Research link: the roadmap plans the unitary Gan–Gross–Prasad programme: the local conjecture (Gan–Gross–Prasad 2009; Aizenbud–Gourevitch–Rallis–Schiffmann 2007; Beuzart-Plessis 2012, 2015; Xue 2023) and the global period formula (Harris 2012; Beuzart-Plessis–Liu–Zhang–Zhu 2019; Beuzart-Plessis–Chaudouard–Zydor 2020). Rests on the README's sources and the texts read.

## Not verifiable

- Fröhlich–Queyrut's and Queyrut's papers are not in this roadmap's manifest and were not read; the citation was checked against the statement of NonordinaryCMSpecialValues §1.3 and ggp p. 18.
- xue-real Proposition 3.6: the extraction loses overbars, so the conjugation of the additive character could not be read there (the first question above).
- Rodier's and Mœglin–Waldspurger's papers behind bp-arch Proposition 4.8.1(i) are not in the manifest; xue-bessel is waived.

## Source issues

- none

## For the human reviewers

- **Not tested.** `TauCetiRoadmap/GanGrossPrasadUnitaryGroups/Suggested.lean` states no declaration, so the build tests no mathematics of this roadmap (unchanged by this pull request).
