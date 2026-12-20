# Review of EllipticCurveModularityImaginaryQuadratic (pull request #4629 at 7bbc75a)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `70f8b4d`, so this round reads the pull request's title and description against this head. Both describe the folder's change correctly: no layer is divided, and four README lines narrow citations of AutomorphicGaloisRepresentationsPartII to §AG2.7.9 and §AG2.0.4, which exist and state what is used. There are no findings, no small corrections and no format notes. The human reviewers have the same two factual points on the main source's status and licence.

## Previous findings

- none to account for: the previous report, of `70f8b4d`, had no finding, no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.3 `solvable_preparation`, as its *Needs:* line cites AutomorphicGaloisRepresentationsPartII §AG2.7.9 for infinitely many decomposed generic primes | F=ℚ(i), p=5: ρ̄=1⊕ε̄; a ρ̄ with Frobenius eigenvalues α, α⁵ in 𝔽₂₅, α⁶=3, at q=13 | 1⊕ε̄: ratio q^{±1} at every split q, never generic. Second: ratio α⁴ of order 6, not 13^{±1}≡3,2 mod 5, generic | hypothesis "decomposed generic" is needed and not vacuous; §AG2.7.9 assumes it too and gives witnesses avoiding a finite set, as §0.3 uses | none |

The rows for the untouched statements stand as in the previous review, of `70f8b4d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.3 `solvable_preparation` | AutomorphicGaloisRepresentationsPartII §AG2.7.9 | yes, "Infinitely many decomposed generic primes" (the branch's copy of that README equals main's) | yes: for continuous decomposed generic `r:G_F→GL_n(k)`, infinitely many witnesses, avoiding any finite set; any number field, any finite field | was the layer AG2.7 on main |
| §8.6 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, the `l`-adic character of an algebraic Hecke character, its Hodge–Tate numbers and weight | yes, as checked at `70f8b4d` | was AG2.0 |
| Layer 8 Dependencies | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes | yes | was AG2.0 |
| supplier contract row for §8.6 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes | yes | was AG2.0 |

- Pull request text: the title and the entry for this roadmap ("no layer is divided"; §AG2.7.9 in the *Needs:* paragraph of `solvable_preparation` in §0.3; §AG2.0.4 in §8.6, in Layer 8's Dependencies and in the contract for §8.6; other citations of that roadmap stay layer citations) agree with the head line for line: the folder differs from `main` in exactly those four README lines, with no heading, layer or Lean declaration added or removed. The description's general statements checked here also hold: merge base `05dde72` of 2026-12-16, and 91 READMEs changed against it. The quoted description is cut after the entry for KloostermanMomentsAndPotentialAutomorphy; what follows was not read.
- Source locators checked against the text: none anew; no line of the folder changed and the four lines changed against `main` carry no source locator. The seeded targets lie in untouched text.
- Cross-roadmap citations resolved: the 4 of the table, on main and in this branch.
- Library declarations opened: none; no Lean statement changed. The five names listed as found nowhere at the pins are target names of supplier roadmaps, as at `70f8b4d`.
- Elaboration: `Suggested.lean` elaborates with three `declaration uses sorry` warnings (lines 45, 73, 88) and nothing else.
- Dependency check: `depcheck: 53 roadmaps, 202 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 05dde72c24b2`.
- Automatic checks: all passed in the worker's run; the note on `import Mathlib` is not raised.
- Another open pull request (#7226) also changes this README, from main's text; the files in which the two heads conflict lie in other folders, not in this one.

Overlap check: read EllipticCurveModularityImaginaryQuadraticPartII, EllipticCurveModularityTotallyReal, PotentialModularityAndCompatibleSystems; nothing shared with the changed text, which states no object and only narrows citations.

Source independence: changed passages only; no passage of the folder changed since `70f8b4d`, and the four lines changed against `main` are citations of another roadmap with no source prose, 0 passages shared. Largest share `openai`, about 43 of about 91 locators. Contents were not compared: no layer is added, removed or reordered.

Research link: the headline `imaginary_quadratic_modularity` is Theorem 1.1 of the OpenAI preprint (2026), which builds on Allen–Khare–Thorne, Caraiani–Newton and Allen et al. (Annals 2023), all cited by the README; the line rests on the README and on `openai` §9 and its reference list.

Scope: mainstream mathematics — the check is of what this revision of a roadmap on main adds: no section, target or source, only four narrowed citations, which passes without more. No venue was verified anew; the headline's own source is the 2026 preprint `openai` (unrefereed, read from its text), as reported to the human reviewers.

## Not verifiable

- The remainder of the pull request's description, after the point where the quoted copy is cut, was not available to this check.
- The algebraic Hecke-character notes cited in §8.6 (second Lemma 1, pp.9–10) were not opened: the sentence that cites them is unchanged.

Automatic checks set aside as false positives: a rerun of the checks without the list of the pull request's own folders reports the other roadmap folders this pull request changes as changes outside the folder; they are the folders named as the pull request's own, each with a review of its own.

## Source issues

- none

## For the human reviewers

- Source status: the source with the largest share of the locators, and the source of the headline `imaginary_quadratic_modularity`, is a 2026 preprint held in a GitHub repository (first entry of the README's References), with no journal reference. This revision adds no target.
- Licence: that preprint is read from `github.com/openai/math`; the repository's licence was not read in this review.
