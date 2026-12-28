# Review of HigherHidaAndColemanTheory (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since `ff00df2`, and the current title and description accurately describe its citation-only revision. There are no findings; one inherited small correction and one inherited format note remain, neither blocking. The fingerprint classifications could not be verified; no new question requires a human decision.

## C01 — Untouched text: README.md, Exact supplier contracts, still contains ten supplier-gap requests

The contracts at lines 1506–1730 still request the two solid-coefficient extensions, the two coherent-correspondence and vanishing extensions, the two Igusa towers, the abelian-type affinoid basis, projective Banach cohomology, support duality and the Klingen integral model. They remain requests rather than citations of supplied statements. These requests are inherited from `main`; this pull request changes none of them. A separate pull request should state each extension in its supplier at the end of the appropriate layer and cite it, or state it here when special to this roadmap.

## N01 — Untouched text: README.md, the AdicCoefficientsAndComparisons contract uses slugs without section numbers

At lines 1495–1497, the three slugs resolve to §§L2.3, L2.7 and L2.8, as the *Needs:* line of §2.2 already records. Adding those numbers before the slugs would make the two lists easier to match.

## Previous findings

- None: the review of `ff00df2` had no R-numbered finding. Its inherited C01 and N01 remain unchanged and are carried above.

## Verified sound

| Statement | Instances tried | Values computed (one side / other side) | Result | Change |
| --- | --- | --- | --- | --- |
| §2.2 refinement route, citing AdicCoefficientsAndComparisons §§L2.3, L2.7, L2.8 | A=ℤ/4; Y=𝔸¹_A⊂ℙ¹_A; F=O_Y²; blow up the infinity divisor | Boundary parameter u: ker(u·)=0; Bl_(u)(ℙ¹_A)=ℙ¹_A; g⁻¹(Y)=Y; O_ℙ¹² restricted to Y=F | Cartier boundary, strict refinement and rank-two extension over a nonreduced base | none |

The rows for untouched statements stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.2 | AdicCoefficientsAndComparisons §L2.3 | head, line 1021 | yes: strictness from topological density | same statement since `ff00df2`; main has the corresponding slug |
| §2.2 | AdicCoefficientsAndComparisons §L2.7 | head, line 1140 | yes: strict Cartier-boundary refinements over noetherian affine bases | same statement since `ff00df2`; main has the corresponding slug |
| §2.2 | AdicCoefficientsAndComparisons §L2.8 | head, line 1165 | yes: finite locally free extension after strict refinement | same statement since `ff00df2`; main has the corresponding slug |
| §2.2 | AutomorphicBundlesPartII §3.1 | main, line 376 | yes: proper geometric correspondence and its coefficient morphism | unchanged supplier |
| §2.2 | AutomorphicBundlesPartII §3.10 | main, line 562 | yes: contracted and expanded supports | unchanged supplier |

- Incremental diff: 0 lines. Base diff: two citation lists changed, at README lines 146 and 273; no section, target, source, supplier or Lean declaration added or removed. All other changed folders belong to the stated PR scope.
- PR prose: “In the other changed READMEs only citations change, or names and numbers that belong to one” covers this folder exactly. Counts independently confirmed: 91 READMEs, 15 Suggested.lean files, one fingerprint record.
- Sources: BP-Hida Lemmas 2.1.4–2.1.6, printed p. 7, reopened for the refinement witness. None of the fifteen seeded targets lies in changed text; the settled sample was not repeated.
- Library declarations opened: 0; Suggested.lean has 0 declarations, so signature and one-tactic probes have no subjects. Direct Lean elaboration passed without warnings.
- Automatic checks at this head, including the targeted build and supplier-gap check: all passed; ten gaps are inherited. Dependency output: `depcheck: 167 roadmaps, 1153 edges, 0 problem(s)`.
- Section output: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Metadata retains `topic = "math.NT"` and `core = true`; no failed automatic check was set aside.
- Filed text: none found.

Overlap check: the earlier audit read PadicFamiliesPartII, AutomorphicBundlesPartII and OverconvergentAutomorphicForms; its ownership conclusions stand, with no changed objects. The compactification inputs remain owned by AdicCoefficientsAndComparisons §§L2.3, L2.7, L2.8. No cited id is reported dropped; the stated rebase policy covers the overlap with #5447.

Source independence: changed passages only — 0 passages and 0 new sources since `ff00df2`; no wording or reuse change to compare. The earlier comparison stands (largest locator share: BP-Coleman); arrangement was not reopened because no layer changed.

Research link: the headline targets are the main theorems of Boxer–Pilloni on higher Hida theory for Siegel modular forms (2026) and higher Coleman theory (2021), with Pilloni's singular-weight results (2020); the changed §2.2 is the compactification input of BP-Hida §2.1. Rests on the README's Summary and References and on BP-Hida p. 7.

Scope: mainstream mathematics — number theory. Boxer–Pilloni, Épijournal Géom. Algébrique 6 (2022), art. 16 (venue read on the article's first page); Boxer–Pilloni, Invent. Math. 244 (2026) and Pilloni, Duke Math. J. 169 (2020), venues as the README gives them with DOIs, the author copies read carrying none; Higher Coleman theory is a preprint beside these. No cited author is the pull request's author.

## Not verifiable

- The fingerprint report could not be made because this head conflicts with the branch it merges into; the classifications in the PR's record were not assessed.
- Humphreys-BGG remains uncertified and outside the change; it was not requested again.
- The previous review's limitation on publisher verification of BP-Hida and Pilloni-Singular remains; no venue was rechecked in this incremental review.

## Source issues

- **Misprint** in BP-Hida at Lemma 2.1.5, printed p. 7: the source says to blow up the open scheme X along the boundary ideal; it should be the ambient compactification X̄ that is blown up; affects the proof.

## For the human reviewers

- none
