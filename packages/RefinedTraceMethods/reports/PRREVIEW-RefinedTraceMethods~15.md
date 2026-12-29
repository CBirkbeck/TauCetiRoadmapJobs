# Review of RefinedTraceMethods (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains in this incremental re-review of zero changed lines since `ff00df2`. The title and description accurately account for this folder’s changes against the merge base. There are no small corrections and one carried format note; the earlier source-status question remains for human reviewers.

## N01 — Three Needs paragraphs still cite the whole spectra-comparison layer

In `TauCetiRoadmap/RefinedTraceMethods/README.md`, §§2.1, 2.6 and 2.11 name EnhancedDerivedSheaves §§E5:spectra-comparison.2, .1 and .2 in their prose (lines 444, 666 and 885), while their Needs paragraphs retain the whole layer (lines 468, 684 and 903). The latter could cite those individual sections, so the relative THH construction need not wait for the concrete-spectra comparison.

## Previous findings

- None: the review of `ff00df2` accepted the folder without findings or small corrections. Its sole format note remains as N01; the folder is byte-for-byte unchanged.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result/change |
|---|---|---|---|
| §2.11 Check named in the PR description, README line 926 | G=C₂, EG=S^∞ with antipodal action; H=1 and H=C₂ | Underlying: cofib(EG₊→S⁰)≃*, π₀X=0. Geometric: EG^{C₂}=∅, cofiber S⁰, π₀Φ^{C₂}X=ℤ. | Pass; the description names the model actually used. |

The rows for untouched statements stand as in the previous review, of `ff00df2`.

- Incremental diff: 0 lines; base diff: 17 insertions and 17 deletions, all in the README; 9 layers retained, no headings or Lean declarations added or removed.
- Source locators checked: 1, Nikolaus–Scholze Proposition II.2.14, proof, Acta p. 255 (ns lines 1984–1994); none of the 15 seeded targets changed since `ff00df2`.
- Supplier passages reread: EnhancedDerivedSheaves §§E5:spectra-comparison.1–.2; no changed section requires a new supplier-citation table. GeneralAlgebraicKTheoryPartII’s intervening citation edits leave this roadmap’s consumer description intact.
- PR description: the citation-repair and infinite-sphere sentences match the base diff; the overall count is 91 READMEs, 15 Suggested.lean files and one fingerprint record. No unlisted outside change was found.
- Automatic checks: the worker reports all passed at this head. Independent dependency output: `depcheck: 167 roadmaps, 1172 edges, 0 problem(s)`. Independent section output: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`. The standalone gate passed every category except its 103 outside-folder reports; the explicit exclusions for the PR’s 91 owned folders leave an empty outside-scope diff.
- Targeted build: `lake build TauCetiRoadmap.RefinedTraceMethods.Suggested` succeeded (only the Mathlib module-system import advisory); direct `lake env lean` elaboration exited 0 with no output.
- Library declarations probed: 0; Suggested.lean declares nothing, so binder checks and one-tactic probes do not apply. Metadata has `topic = "math.KT"` and `core = true`.
- Filed text: none found.

Overlap check: read RefinedTraceMethodsPartII, HabiroCohomologyFoundationsPartII and HabiroCohomologyFoundations. RefinedTraceMethods owns the general trace comparisons; Part II owns singular-ring calculations; HabiroCohomologyFoundations owns the algebraic q-Hodge objects and its Part II their trace applications. No new object or ownership change in this diff.

Source independence: changed passages only: 0 changed roadmap passages to compare; the description’s §2.11 witness was rechecked against 1 source. Largest share remains w, 66 of 318 locators, from the previous audit. No layer was added, removed or reordered, so the arrangement comparison stands.

Research link: the layers state the trace theorems of Dundas–Goodwillie–McCarthy (1997) and Clausen–Mathew–Morrow (2018), the Cartier description of Antieau–Nikolaus (2018), Wagner's q-Hodge comparison over ku (2025) and the Beilinson square of Antieau–Mathew–Morrow–Nikolaus (2020). The line rests on the README's overview and the sources cmm, an, ammn and w.

Scope: mainstream mathematics — algebraic K-theory and trace methods: Nikolaus–Scholze, Acta Math. 221 (2018), read in the journal's file; Clausen–Mathew–Morrow and Antieau–Nikolaus, J. Amer. Math. Soc. 34 (2021), and Dundas, Acta Math. 179 (1997), per their entries; Wagner (arXiv 2025) is a preprint resting on these. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: the head conflicts with its merge destination, so no merged fingerprint report could be made; the record’s kinds and the description’s classification counts were not verified.
- Source limitations from the previous review stand: the arXiv page cited for BMS Lemma 2.5 was not compared with that edition; journal data for cmm, an and ammn were not independently verified on publisher pages this round.

Automatic checks set aside as false positives: the rule against changes beyond the pull request’s declared scope flags other roadmap folders expressly included in this pull request; excluding those declared folders leaves no changes beyond its scope.

## Source issues

- none

## For the human reviewers

- **Scope/Licence (unchanged by this pull request).** The source with the largest share of locators, `w` (66 of 318), is a 2025 arXiv preprint (Wagner); `d-thesis` is a 2025 Ph.D. thesis.
