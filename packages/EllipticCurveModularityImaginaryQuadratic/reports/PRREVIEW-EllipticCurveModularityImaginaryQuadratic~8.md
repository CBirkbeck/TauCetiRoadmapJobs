# Review of EllipticCurveModularityImaginaryQuadratic (pull request #4629 at 70f8b4d)

**Verdict:** accepted

**Summary.** An incremental re-review of 56 changed lines since `77fcae4`, with the pull request's title and description read against this head. The previous small correction is repaired on both sides: Layer 8's Dependencies now cite AutomorphicGaloisRepresentationsPartII §AG2.0.4 for the all-prime avatar and local dictionary, and the description has an entry for this roadmap that matches the README. The other 55 changed lines are the generated `PROGRESS.md` and `STATUS.md` that arrived with the merge of `main`; against `main` the folder differs in four README lines only. There are no findings, no small corrections and no format notes. The human reviewers have the same two factual points on the main source's status and licence.

## Previous findings

- C01 (the previous report's only remark; it had no finding) — repaired: Layer 8's Dependencies read "the all-prime avatar/local dictionary of AutomorphicGaloisRepresentationsPartII §AG2.0.4", and the description now has an entry for this roadmap naming §AG2.7.9 and §AG2.0.4. The repair introduces no new problem.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Layer 8 Dependencies, as they cite §AG2.0.4 for the "all-prime avatar/local dictionary" | χ=‖·‖ over ℚ; ψ of E: y²=x³−x over ℚ(i), ψψᶜ=‖·‖⁻¹ | §AG2.0.4: a=−1, r(‖·‖)=ε_ℓ, HT {−1}, wt −2, \|χ\|=‖·‖^{−(−2)/2}=‖·‖; r(ψ)r(ψᶜ)=ε_ℓ⁻¹, HT sum 0+1=1=−(−1) | both sides agree with §8.6's det H¹(E)=ε⁻¹; character defined for every ℓ, local law at v∤ℓ | none |

The rows for the untouched statements stand as in the previous review, of `77fcae4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 8 Dependencies | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, "The `l`-adic character `r_{l,ι}(χ)` of an algebraic Hecke character, its Hodge–Tate numbers and its weight" (this branch's copy of that README is main's) | yes: the unique `r_{l,ι}(χ)` for every prime `l` and every number field, the local law at `v ∤ l`, the Hodge–Tate numbers | the changed item; was "AG2.0" |
| Layer 8 Dependencies | AutomorphicGaloisRepresentations §3.13 | yes | yes | same sentence, unchanged item |
| Layer 8 Dependencies | AbelianSchemesAndArithmeticModuli A6 | yes | yes, as a layer citation | same sentence, unchanged item |

- Source locators checked against the text: none anew; the changed README line is a citation of another roadmap and carries no source locator. The seeded targets lie outside the changed text.
- Cross-roadmap citations resolved: the 3 of the table; the remaining citations of AutomorphicGaloisRepresentationsPartII (AG2.5–AG2.7, AG2.P, AG2.4–AG2.7) are layer citations, as the description says.
- Library declarations opened: none; the diff touches no Lean statement. `AlgHeckeChar.galoisChar` is a target name of §AG2.0.4, not a pinned declaration.
- Elaboration: `Suggested.lean` elaborates with three `declaration uses sorry` warnings (lines 45, 73, 88) and nothing else.
- Dependency check: `depcheck: 38 roadmaps, 166 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the note on `import Mathlib` is not raised.
- Pull request text: the title and the description's entry for this roadmap agree with the head (§AG2.7.9 in §0.3; §AG2.0.4 in §8.6, in Layer 8's Dependencies and in the contract row; no layer divided). 91 READMEs change against `main`, as the description says. Against `main` the folder changes by 4 README lines, with no heading, layer or Lean declaration added or removed; `PROGRESS.md` and `STATUS.md` equal main's. Every file changed outside this folder lies in a roadmap folder named as the pull request's own.
- Open pull request #5417 also changes this README; the two heads merge cleanly.

Overlap check: read EllipticCurveModularityImaginaryQuadraticPartII, EllipticCurveModularityTotallyReal, PotentialModularityAndCompatibleSystems; nothing shared with the changed text, which states no object and only narrows a citation.

Source independence: changed passages only; the one changed README line is a citation of another roadmap with no source prose, 0 passages shared. Largest share `openai`, about 43 of about 91 locators. Contents were not compared: the diff adds, removes and reorders no layer.

Research link: the headline `imaginary_quadratic_modularity` is Theorem 1.1 of the OpenAI preprint (2026), which builds on Allen–Khare–Thorne, Caraiani–Newton and Allen et al. (Annals 2023), all cited by the README; the line rests on the README and on `openai` §9 and its reference list.

## Not verifiable

- The algebraic Hecke-character notes cited in §8.6 (second Lemma 1, pp.9–10) were not opened: the sentence that cites them is unchanged.

## Source issues

- none

## For the human reviewers

- Scope: the source with the largest share of the locators, and the source of the headline `imaginary_quadratic_modularity`, is a 2026 preprint held in a GitHub repository (first entry of the README's References), with no journal reference.
- Licence: that preprint is read from `github.com/openai/math`; the repository's licence was not read in this review.
