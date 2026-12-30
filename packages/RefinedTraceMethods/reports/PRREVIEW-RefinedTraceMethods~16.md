# Review of RefinedTraceMethods (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains. The 60 changed lines since `5ec944d` belong to generated progress and status files inherited from main; the README and Suggested.lean are unchanged. There are no small corrections and one carried format note; the earlier source-status question remains for human reviewers.

## N01 — Three Needs paragraphs still cite the whole spectra-comparison layer

In `TauCetiRoadmap/RefinedTraceMethods/README.md`, §§2.1, 2.6 and 2.11 name EnhancedDerivedSheaves §§E5:spectra-comparison.2, .1 and .2 in their prose (lines 444, 666 and 885), while their Needs paragraphs retain the whole layer (lines 468, 684 and 903). The latter could cite those individual sections, so the relative THH construction need not wait for the concrete-spectra comparison.

## Previous findings

- None: the review of `5ec944d` accepted the folder without findings or small corrections. Its format note remains as N01; the two reviewed files are unchanged.

## Verified sound

| Statement | Instances tried | Values computed from the complexes | Values stated in the README | Result/change |
|---|---|---|---|---|
| §1.4 ground-ring computations, cited by the updated progress text | M=k[0], b=B=0; n=−2,0,2; k=ℤ and k=0 | CC: (0,k,k); CC⁻: (k,k,0); CP: (k,k,k). All differentials vanish; u has degree −2. | HC: (0,k,k); HC⁻: (k,k,0); HP: (k,k,k). For k=0 every entry vanishes. | Agree; no PR-owned statement changed. |

The rows for untouched statements stand as in the previous review, of `5ec944d`.

- Incremental diff: 60 lines, entirely PROGRESS.md and STATUS.md; both equal their merge-base versions. README and Suggested.lean have identical blobs at both review heads. The PR's base diff remains 17 insertions and 17 deletions in README, retaining all 9 layers and all headings.
- Source locators checked: 1, Nikolaus–Scholze Proposition II.2.14, proof, Acta p. 255 (ns lines 1984–1994), for the description's infinite-sphere witness: underlying cofiber contractible, geometric fixed-point cofiber S⁰. None of the 15 seeded targets changed.
- Supplier passages reread: EnhancedDerivedSheaves §§E5:spectra-comparison.1–.2 at this head support N01's narrower citations. No section changed in this re-review, so there is no new supplier-citation table.
- PR text matches this folder's base diff; the overall totals are 91 READMEs, 15 Suggested.lean files and one fingerprint record. Excluding the 91 declared folders, their family indices and that record leaves no outside-scope change. The #6810 copy of this README equals main and introduces no conflicting change.
- Automatic checks: the worker reports every check passed, including the targeted build, dependency, section and supplier-gap checks. Independent dependency output: `depcheck: 169 roadmaps, 1180 edges, 0 problem(s)`. Independent section output: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Targeted build succeeded, with only the Mathlib module-system import advisory; direct `lake env lean` elaboration exited 0 with no output. Suggested.lean has 0 declarations, so binder checks and one-tactic probes do not apply. Metadata retains `core = true`.
- Filed text: none found.

Overlap check: read RefinedTraceMethodsPartII, HabiroCohomologyFoundationsPartII and HabiroCohomologyFoundations at #6810; their ownership sections equal main's. RefinedTraceMethods owns general trace comparisons; its Part II owns singular-ring calculations; HabiroCohomologyFoundations owns algebraic q-Hodge objects and its Part II their trace applications. No ownership changed in this re-review.

Source independence: changed passages only: 0 changed PR-owned roadmap passages to compare; the description's §2.11 witness was rechecked against 1 source. Largest share remains w, 66 of 318 locators, from the previous audit. No layer was added, removed or reordered, so the arrangement comparison stands.

Research link: the layers state the trace theorems of Dundas–Goodwillie–McCarthy (1997) and Clausen–Mathew–Morrow (2018), the Cartier description of Antieau–Nikolaus (2018), Wagner's q-Hodge comparison over ku (2025) and the Beilinson square of Antieau–Mathew–Morrow–Nikolaus (2020). The line rests on the README's overview and the sources cmm, an, ammn and w.

Scope: mainstream mathematics — algebraic K-theory and trace methods: Nikolaus–Scholze, Acta Math. 221 (2018), read in the journal's file; Clausen–Mathew–Morrow and Antieau–Nikolaus, J. Amer. Math. Soc. 34 (2021), and Dundas, Acta Math. 179 (1997), per their entries; Wagner (arXiv 2025) is a preprint resting on these. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The worker could not produce the fingerprint report; this review does not infer the record's kinds or verify the description's classification counts.
- Source limitations from the previous review stand: the arXiv page cited for BMS Lemma 2.5 was not compared with that edition; journal data for cmm, an and ammn were not independently verified on publisher pages this round.

## Source issues

- none

## For the human reviewers

- **Scope/Licence (unchanged by this pull request).** The source with the largest share of locators, `w` (66 of 318), is a 2025 arXiv preprint (Wagner); `d-thesis` is a 2025 Ph.D. thesis.
