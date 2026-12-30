# Review of EllipticCurveModularityImaginaryQuadratic (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Accepted, with no findings, small corrections or format notes. Since `5ec944d` the folder changed only by a merge of `main`, which brought `main`'s `PROGRESS.md` and `STATUS.md`; the pull request's own change to this roadmap is still the four narrowed citations of AutomorphicGaloisRepresentationsPartII, which resolve and state what is used. The source-status and licence points remain for the human reviewers.

## Previous findings

- None: the review of `5ec944d` had no findings, small corrections or format notes.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.3 `solvable_preparation`, the witness q>5 from the cited §AG2.7.9 (ordered nonratio test, arithmetic Frobenius, cyclotomic determinant) | F=ℚ(i), p=3; q=13 with M=[[0,−1],[1,0]] and I; q=17 with D=diag(1,2) and N of characteristic polynomial x²+x+2 | q=13≡1 (mod 3): det M=1, eigenvalues ±i∈𝔽₉, ratios −1,−1≠1; I has ratio 1=q. q=17≡2: D ratios 2,2=q; N eigenvalues α,α³ of order 8, det α⁴=2, ratios α^{±2}≠2 | M and N pass, I and D fail: the local test separates, and repeated-ratio cases are excluded only when the ratio equals q. Existence of a global ρ̄ is not tested. | none |

The rows for untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.3 `solvable_preparation` | AutomorphicGaloisRepresentationsPartII §AG2.7.9 | yes, heading "Infinitely many decomposed generic primes" | yes: infinitely many witnesses, avoiding any finite set; any number field, any finite field, no irreducibility required | supplies the retained prime q>5 |
| §8.6 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, heading on the ℓ-adic character of an algebraic Hecke character | yes: `AlgHeckeChar.galoisChar`, its local reciprocity law and labelled Hodge–Tate numbers | the converse stays with AutomorphicGaloisRepresentations §3.13, which exists |
| Layer 8 Dependencies | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes | yes | same dictionary |
| Supplier contract for §8.6 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes | yes | this branch's supplier README equals `main`'s |

- Change verified: since `5ec944d`, 66 lines in `PROGRESS.md` and `STATUS.md` only, identical to `main` (they are `main`'s text, not the pull request's). Against the merge base `47be388` the folder changes by four citation lines of `README.md`: 0 headings, layers, targets, declarations or suppliers added or removed; `core = true` is present.
- Pull request text: "In the other changed READMEs only citations change" describes this folder; the counts "91 READMEs and 15 `Suggested.lean` files" and the classification file agree with the diff against `main` at this head; nothing outside roadmap folders changes except that record file.
- Sources: 0 new locators checked; the seeded sample falls in no changed passage.
- Citations: 4 of 4 changed citations resolved in the supplier as it is at this head and on `main`.
- Libraries and signatures: 0 library declarations opened anew; no Lean declaration changed; the four elaborated signatures keep their explicit hypotheses.
- Automatic checks: every worker check passed (targeted build and supplier-gap check included). Independent elaboration of `Suggested.lean`: exit 0, `sorry` warnings only (three theorems).
- Dependency check: `depcheck: 168 roadmaps, 1180 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Filed text: none found.

Overlap check: read EllipticCurveModularityImaginaryQuadraticPartII, EllipticCurveModularityTotallyReal and PotentialModularityAndCompatibleSystems; nothing shared is introduced by the citation changes, and no id is dropped. Two other open pull requests change this roadmap and merge cleanly with this one.

Source independence: changed passages only; 0 changed prose passages and 0 new source comparisons. No layer is added, removed or reordered, so the earlier arrangement comparison stands. Largest share remains `openai` (approximately 43 of 91 locators, as counted earlier).

Research link: the headline `imaginary_quadratic_modularity` is Theorem 1.1 of the OpenAI preprint (2026), which builds on Allen–Khare–Thorne, Caraiani–Newton and Allen et al. (Annals 2023), all cited by the README; the line rests on the README and on `openai` §9 and its reference list.

Scope: mainstream mathematics — the check is of what this revision of a roadmap on main adds: no section, target or source, only four narrowed citations, which passes without more. No venue was verified anew; the headline's own source is the 2026 preprint `openai` (unrefereed, read from its text), as reported to the human reviewers.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: the fingerprint report could not be made at this head, so the kinds the pull request's record gives were neither checked nor inferred.
- The algebraic Hecke-character notes cited in §8.6 were not opened; that citation is unchanged.

## Source issues

- none

## For the human reviewers

- Source status: the principal source and source of `imaginary_quadratic_modularity` is the 2026 OpenAI preprint in the README's first reference, hosted on GitHub with no journal reference. This revision adds no target.
- Licence: that preprint is read from `github.com/openai/math`; the repository's licence was not read in this review.
