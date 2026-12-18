# Review of AdmissiblePairsAndPadicHodgeStructures (pull request #4629 at 7bbc75a)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `d6ad8f0` (0 lines), so this round reads the pull request's title and description against this head. Every sentence of the description that bears on this roadmap, and every count it gives for the section checker, agrees with the head. There is no finding and no small correction; two format notes are carried and do not block; one fact is put to the human reviewers.

## N01 — Untouched text: sources are still cited by line numbers of a text extraction

"HKII line 2577; HKI line 2167" under §3.3 and "HKI line 1925" under §2.7 stand beside theorem and printed-page locators and can be deleted; many lines of the README, the References entries included, carry such a reference. A reader holding the arXiv text cannot use them.

## N02 — ReductiveGroups 3A.8 is added by two open pull requests

#2450 adds a different 3A.8 at the end of the same layer; the second to merge renumbers its addition and its citations (here: §5.2, Layer 5's Dependencies, Scope and ownership, the contract for ReductiveGroups). The description says so in its ReductiveGroups entry.

## Questions for the author

- Carried, §12.3 being unchanged: "every classical fibre of V=Λ[1/p] is the rational Tate module of the étale quotient … of an elliptic curve with good ordinary reduction" — does S contain the cusps? The conclusion needs one de Rham classical point only, so "every" could read "a". The README does not say whether S is the open or the compactified ordinary locus.

## Previous findings

The review of `d6ad8f0` had no finding (no R-numbered point) and no small correction. Its other remarks:

- N01 (extraction line numbers) — not repaired, untouched text: carried as N01.
- N02 (two adders of ReductiveGroups 3A.8) — unchanged: carried as N02.

## Verified sound

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| ReductiveGroups §3.6 (`ker(Ad) = Z(G)`, G connected, characteristic zero), as the description states it and §1.1 here uses it | `GL₂` over `Q_p`; `O₂`; `G_a ⋊ G_m` with `t·x = t^p x` in characteristic p | `GL₂`: kernel = scalars = centre. `O₂`: kernel `SO₂`, centre `{±1}`. Characteristic p: `G_a` lies in the kernel, centre trivial | Agrees: both hypotheses are needed and both are stated, in §3.6 and in this README's contract; §1.1 applies it to connected G over `Q_p` |

Rows for untouched statements stand as in the previous review, of `d6ad8f0`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.1 (unchanged; named by the description) | ReductiveGroups §3.6 | yes, heading "3.6 The kernel of the adjoint representation" at this head | yes: connected affine group of finite type over a field of characteristic zero, kernel of Ad is the centre | cited in §1.1's API, its needs line, Layer 1's Dependencies, Scope and ownership and the contract |
| §3.3 (unchanged) | PadicHodgeTheory §4.7 | yes, heading "4.7 Open image over a field with algebraically closed residue field" | yes, as in the previous review | — |
| §5.2 (unchanged) | ReductiveGroups §3A.8 | yes, bold label "3A.8 Vector stabilizers and quasi-affine homogeneous spaces" | yes: smooth affine group over a field, quotient by a vector stabilizer is the orbit | see N02 |

- Pull request text, read in full (the paragraph on this roadmap included), against this head. Title: the pull request still divides layers of other roadmaps; in this one "no layer is divided", which the 13 unchanged layer headings confirm. "merge base `05dde72`": true. "`main` was last merged on 2026-12-16": the last merge of main on the branch is `70f8b4d`, of that date. "the 91 changed READMEs": 91 README files differ from the merge base.
- Section-checker counts recomputed: at this head 10 CYCLE, 702 UNRESOLVED, 70 HELD, 1420 NO-NEEDS, 10 UNSECTIONED, 1800 SLUG; on the tree of the merge base 9, 702, 70, 1423, 49, 1800; against the merge base, one new CYCLE (EllipticCurveModularity R29.3.2 → R28.6.2 → R29.3.2), one new UNRESOLVED (DiamondsAndVStacksPartII line 776, AdicSpacesPartIV §R4.10) and one new NO-NEEDS (IntegralLattices 7A). All as the description says. The ten unsectioned layers are the ten it names. AdicSpacesPartIV §R4.10 is a heading on main and absent at the merge base, as stated.
- The description's paragraph on this roadmap against the README: no line names IgusaVarietiesAndTorsionConcentration (0 occurrences; the one removed heading is that supplier's contract, which the paragraph states); no `gap:` token and no "must provide"; §12.3's needs line cites HodgeTateAndCanonicalSubgroups §5.1, PadicHodgeTheory §§7.1–7.2 and VectorBundlesAndIsocrystals §6.1; §2.7 cites AInfCohomology §§AI.2.1–AI.2.3; VectorBundlesAndIsocrystals is cited by §§1.1, 2.1, 2.2, 4.1, 4.2, 6.1, with the layer citation kept in Scope and ownership.
- Changes since `d6ad8f0`: none in the folder; three files in two other folders of the pull request (DiamondsAndVStacksPartII, EllipticCurveModularity), neither of which this README names as a supplier of a changed passage.
- Against the merge base: 13 layers kept, none retitled; `Suggested.lean` declares nothing and differs in one docstring line.
- Source locators checked against the text: 0 new; no passage changed. Seeded sample: no sampled target lies in a changed passage; all stand as in earlier reviews.
- Automatic checks at this head: all passed. Dependency check: `depcheck: 43 roadmaps, 163 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdmissiblePairsAndPadicHodgeStructures/Suggested.lean` exits 0 with no output; it declares nothing, so there is no one-tactic probe and no `#check` comparison.

Overlap check: read BunGAndNewtonStrata, HeckeStacksAndLocalShtukas, PadicHodgeTheoryPartII; nothing shared. The first two supply this roadmap; the "admissible pairs" of PadicHodgeTheoryPartII are `(b,μ)` pairs, a different object. The other open pull request changing this folder (#5417) merges cleanly.

Source independence: changed passages only; no passage changed since `d6ad8f0`, so 0 passages compared with 0 sources; largest share of locators HKII; the arrangement was not compared, since no layer is added, removed or reordered.

Research link: the roadmap plans Howe–Klevdal, Admissible pairs and p-adic Hodge structures I and II (2023): the two-lattice CM criterion and transcendence of the de Rham lattice (I), and the bi-analytic Ax–Lindemann theorem (II). Rests on the README's summary and its HKI and HKII citations.

Scope: mainstream mathematics — Howe–Klevdal I, Algebra & Number Theory 20 (2026), 971–1028, and II, Inventiones mathematicae 244 (2025), 455–530, state the headline targets; venues verified from the arXiv journal reference and DOI of I and the Crossref record of II's DOI. No cited author matches the pull request's author.

## Not verifiable

- The description's entries for the other roadmap folders were read only where they name this roadmap (PadicHodgeTheory, ReductiveGroups); each has a review of its own.

## Source issues

- none

## For the human reviewers

- Two results are conditional on inputs no roadmap or cited source proves: the type theorem §6.4 and its consumers (Layers 11–12) on the arbitrary-field de Rham criterion of the Conventions; §12.4 on basic Hodge-type uniformization, attributed by HKII footnote 7 to Daniels–van Hoften–Kim–Zhang.
