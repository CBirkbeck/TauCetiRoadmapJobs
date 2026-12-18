# Review of AdmissiblePairsAndPadicHodgeStructures (pull request #4629 at d6ad8f0)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `70f8b4d` (0 lines), so this round reads the pull request's title and description against this head and makes the scope check, which the earlier report did not record. The title and the quoted description agree with the head where they bear on this roadmap, and the roadmap passes the scope tests on its own. There is no finding and no small correction; two format notes are carried and do not block; one fact is put to the human reviewers.

## N01 — Untouched text: sources are still cited by line numbers of a text extraction

"HKII line 2577; HKI line 2167" under §3.3 and "HKI line 1925" under §2.7 stand beside theorem and printed-page locators and can be deleted; 122 lines of the README carry such a reference, the References entries included. A reader holding the arXiv text cannot use them.

## N02 — ReductiveGroups 3A.8 is added by two open pull requests

#2450 adds a different 3A.8 at the end of the same layer; the second to merge renumbers its addition and its citations (here: §5.2, Layer 5's Dependencies, Scope and ownership, the contract for ReductiveGroups).

## Questions for the author

- Carried, §12.3 being unchanged: "every classical fibre of V=Λ[1/p] is the rational Tate module of the étale quotient … of an elliptic curve with good ordinary reduction" — does S contain the cusps? The conclusion needs one de Rham classical point only, so "every" could read "a". The README does not say whether S is the open or the compactified ordinary locus.

## Previous findings

The review of `70f8b4d` had no finding (no R-numbered point) and no small correction. Its other remarks:

- N01 (extraction line numbers) — not repaired, untouched text: carried as N01.
- N02 (two adders of ReductiveGroups 3A.8) — unchanged: carried as N02.

## Verified sound

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| PadicHodgeTheory §4.7 (Serre openness), as the description states it and as §3.3 here uses it | `K=Q̆_p`, `V=Q_p(1)`; `K=Q_p`, sum of unramified characters `u`, `u^a`, `a` irrational; quadratic character of `Q̆_p(√p)` | Image `Z_p^×`, open in `Q_p^×`. Finite residue field: image of dimension 1, closure `G_m²` of dimension 2, not open. `G=μ₂`, image `{±1}=G(Q_p)`, open | Agrees: §3.3 applies it over a strict field and, for a non-strict F, only after base change to the completed maximal unramified extension |

Rows for untouched statements stand as in the previous review, of `70f8b4d`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §3.3 (unchanged; the one citation the description names) | PadicHodgeTheory §4.7 | yes, heading "4.7 Open image over a field with algebraically closed residue field" at this head | yes: image of a Hodge–Tate representation open in the `Q_p`-points of its Zariski closure, residue field algebraically closed | its consumer line names this roadmap's §3.3 |

- Pull request text: the title and the quoted part of the description read against this head. "merge base `05dde72`": the merge base is `05dde72`. "the 91 changed READMEs": 91 README files differ from the merge base. "`main` was last merged on 2026-12-16": the last merge of main on the branch is `70f8b4d`, dated 2026-12-16. The PadicHodgeTheory entry (a new §4.7, used by this roadmap, citing AdelicAlgebraicGroups §4.2, NoncommutativeAndEquivariantIwasawa §0.13a, ReductiveGroupsPartII §RG2.0.2): §4.7 is there with that needs line, and this README cites it in §3.3 and in the contract for PadicHodgeTheory.
- Changes since `70f8b4d`: none in the folder; thirteen files in ten other folders of the pull request, none of which this README cites (0 occurrences of each name). Nothing outside `TauCetiRoadmap/` differs from the merge base.
- Against the merge base: 13 layers kept, none retitled; `Suggested.lean` declares nothing and differs in one docstring line; one supplier subsection (IgusaVarietiesAndTorsionConcentration) is gone and the README no longer names that roadmap.
- Source locators checked against the text: 0 new; no passage changed. Seeded sample: no sampled target lies in a changed passage; all stand as in earlier reviews.
- Automatic checks at this head: all passed. Dependency check: `depcheck: 40 roadmaps, 149 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdmissiblePairsAndPadicHodgeStructures/Suggested.lean` exits 0 with no output; no declaration, so no one-tactic probe or `#check` comparison.
- Scope evidence: field, arithmetic geometry (p-adic Hodge theory). Venues read from the arXiv record of 2308.11065 (journal reference Alg. Number Th. 20 (2026) 971–1028, DOI 10.2140/ant.2026.20.971) and from the Crossref record of DOI 10.1007/s00222-025-01400-6 (Inventiones mathematicae 244 (2025), 455–530). Authors Sean Howe and Christian Klevdal; the pull request's author is `roed-math`: no match. Fit: suppliers on main (RelativeFarguesFontaine, BunGAndNewtonStrata, PadicHodgeTheory); no headline is statable at the pins, each docstring line naming the missing carrier.

Overlap check: read BunGAndNewtonStrata, HeckeStacksAndLocalShtukas, PadicHodgeTheoryPartII; nothing shared. The first two supply this roadmap; the "admissible pairs" of PadicHodgeTheoryPartII are `(b,μ)` pairs, a different object. The other open pull request changing this folder (#5417) merges cleanly.

Source independence: changed passages only; no passage changed since `70f8b4d`, so 0 passages compared with 0 sources; largest share of locators HKII; the arrangement was not compared, since no layer is added, removed or reordered.

Research link: the roadmap plans Howe–Klevdal, Admissible pairs and p-adic Hodge structures I and II (2023): the two-lattice CM criterion and transcendence of the de Rham lattice (I), and the bi-analytic Ax–Lindemann theorem (II). Rests on the README's summary and its HKI and HKII citations.

Scope: mainstream mathematics — Howe–Klevdal I, Algebra & Number Theory 20 (2026), 971–1028, and II, Inventiones mathematicae 244 (2025), 455–530, state the headline targets; venues verified from the arXiv journal reference and DOI of I and the Crossref record of II's DOI. No cited author matches the pull request's author.

## Not verifiable

- The description is quoted up to a cut inside its entry for PadicHodgeTheory; what follows, including its paragraph on this roadmap, was not read this round. The review of `70f8b4d` read that paragraph against a README identical to this one.
- The description's tree-wide counts of the section checker (cycles, unresolved, unsectioned) were not recomputed; no sentence about this folder depends on them.

## Source issues

- none

## For the human reviewers

- Two results are conditional on inputs no roadmap or cited source proves: the type theorem §6.4 and its consumers (Layers 11–12) on the arbitrary-field de Rham criterion of the Conventions; §12.4 on basic Hodge-type uniformization, attributed by HKII footnote 7 to Daniels–van Hoften–Kim–Zhang.
