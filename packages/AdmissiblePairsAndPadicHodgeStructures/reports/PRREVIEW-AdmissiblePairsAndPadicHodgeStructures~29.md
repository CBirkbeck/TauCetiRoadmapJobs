# Review of AdmissiblePairsAndPadicHodgeStructures (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** An incremental re-review of the 43 lines changed since `5ec944d`: all of them are in the generated `STATUS.md` and `PROGRESS.md`, brought in by a merge of `main`; the README, `Suggested.lean` and `metadata.toml` are identical. There is no finding. The description's section counts were updated with the merge and agree with the classification file. One small correction (the phrase "outside the cusps" in the route of §12.3) and two format notes are carried and do not block; one fact is put to the human reviewers.

## C01 — In §12.3, "a classical point outside the cusps" has good ordinary reduction only if the cuspidal residue discs are excluded, not just the cusps

The route (README line 1937) reads "the fibre of V=Λ[1/p] at a classical point outside the cusps, and one such point is enough, is the rational Tate module of the étale quotient … of an elliptic curve with good ordinary reduction". HodgeTateAndCanonicalSubgroups §5.1, from which S is imported, includes boundary charts (its Check: at a cusp `H_m = μ_{p^m}`, `H_m^∨ = ℤ/p^m`). If S is the ordinary locus of the compactified curve, a classical point of a cuspidal disc other than the cusp is a Tate curve, with multiplicative and not good reduction, so the clause holds only with "the cusps" read as those discs. No stated result depends on it: Liu–Zhu Theorem 1.3 needs one classical point, and the fibre is unramified of Hodge–Tate weight zero at the Tate-curve points too.

The smallest change: "at a classical point of good reduction, and one such point is enough".

## N01 — Untouched text: sources are still cited by line numbers of a text extraction

"HKII line 2882" under §12.3, "HKII line 2577; HKI line 2167" under §3.3 and the like throughout `TauCetiRoadmap/AdmissiblePairsAndPadicHodgeStructures/README.md` stand beside theorem and printed-page locators and can be deleted; a reader holding the arXiv text cannot use them.

## N02 — ReductiveGroups 3A.8 is added by two open pull requests

#2450 adds a different 3A.8 at the end of the same layer; the second to merge renumbers its addition and its citations (here: §5.2, Layer 5's Dependencies, Scope and ownership, the contract for ReductiveGroups). The description says so in its ReductiveGroups entry.

## Previous findings

The review of `5ec944d` had no finding (no R-numbered point). Its other remarks:

- C01 ("outside the cusps" in §12.3) — not repaired: the sentence stands as it was; carried as C01.
- N01 (extraction line numbers) — not repaired, untouched text: carried as N01.
- N02 (two adders of ReductiveGroups 3A.8) — unchanged: carried as N02.

## Verified sound

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| §12.3 route: V=Λ[1/p] is de Rham with trivial Hodge filtration (the statement C01 touches) | good ordinary point; Tate-curve point of a cuspidal disc; the cusp | Good ordinary: fibre is `V_p` of the étale quotient, unramified, weight 0. Tate curve: `H_m^∨ = ℤ/p^m`, trivial character, weight 0, reduction multiplicative | Conclusion holds at all three; the clause "good ordinary reduction" fails at the second: C01 |
| §12.3 Check: finite-level degrees | p=2, m=1,2,3; p=3, m=1,2 | `p^(m−1)(p−1)`: 1,2,4; 2,6. `#(ℤ/p^m)^×`: 1,2,4; 2,6 | Agrees |
| The description's counts against the classification file | 48 `strengthened` entries; 85 editorial blocks | Editorial `sections` sum to 2422; 2422+48 = 2470; 85 roadmaps with editorial blocks plus one with strengthened entries only = 86 | Agrees with "2470 … 86 … 2422 … 48" |

Rows for untouched statements stand as in the previous review, of `5ec944d`.

No section of this roadmap changed since `5ec944d`, so no supplier citation is new. The suppliers the pull request's changed sections cite gained text from `main` in the merge, so those citations were resolved again at this head:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.1 | ReductiveGroups §3.6 | yes | yes: ker(Ad)=Z(G) for connected affine G of finite type in characteristic zero | section text unchanged by the merge |
| §3.3 | PadicHodgeTheory §4.7 | yes | yes: openness of a Hodge–Tate image in its Zariski closure, residue field algebraically closed | only the layer's Dependencies sentence about §4.7 was reworded |
| §5.2 | ReductiveGroups §3A.8 | yes | yes: quotient by a vector stabilizer is the quasi-affine orbit, smooth affine G over a field | see N02 |
| §12.3 | HodgeTateAndCanonicalSubgroups §5.1 | yes; README unchanged since `5ec944d` | yes: `H_m^∨`, the torsor tower, degree `p^{m−1}(p−1)` at F=Q | includes boundary charts; see C01 |
| §12.3 | AlgebraicModularFormsAndSerreWeights §3.5 | yes | yes: the Igusa interpretation; the merge changed only that roadmap's §6.2 needs and a contract row | |

- Change since `5ec944d`: `STATUS.md` (36 lines) and `PROGRESS.md` (7 lines), both generated progress blocks from `main` describing the library's bilattice category and elementary-divisor results; they add no section, target or source. README, `Suggested.lean`, `metadata.toml` identical.
- Pull request text against this head: title, opening paragraphs, the entry for this roadmap ("all eight"; §§2.7, 4.2, 12.3 strengthened, recorded under those three keys; IgusaVarietiesAndTorsionConcentration no longer a supplier), the ReductiveGroups and PadicHodgeTheory entries, the counts. 91 README files and 15 `Suggested.lean` files differ from the merge base, as the description says. No sentence contradicted.
- Against the merge base `47be388`: 13 layers kept, none retitled; one heading removed (the contract for IgusaVarietiesAndTorsionConcentration, which the description states); `Suggested.lean` declares nothing.
- Automatic checks at this head: all passed. Dependency check: `depcheck: 169 roadmaps, 1185 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdmissiblePairsAndPadicHodgeStructures/Suggested.lean` exits 0 with no output; it has no `sorry`, no `set_option` and no declaration, so there is no one-tactic probe and no `#check` comparison.
- Source locators checked this round: none new (no passage of the README changed); the seeded sample falls in untouched text and stands as in earlier reviews.
- `metadata.toml`: `topic = "math.NT"`, `core = true`.
- Filed text: none found.

Overlap check: read BunGAndNewtonStrata, HeckeStacksAndLocalShtukas, PadicHodgeTheoryPartII; nothing shared. One other open pull request (#6810) touches this folder and merges cleanly with this one.

Source independence: changed passages only; 0 passages compared (the changed lines are generated status text, citing no source), none shared; largest share of locators HKII; the arrangement was not compared, since no layer is added, removed or reordered.

Research link: the roadmap plans Howe–Klevdal, Admissible pairs and p-adic Hodge structures I and II (2023): the two-lattice CM criterion and transcendence of the de Rham lattice (I), and the bi-analytic Ax–Lindemann theorem (II). Rests on the README's summary and its HKI and HKII citations.

Scope: mainstream mathematics — Howe–Klevdal I, Algebra & Number Theory 20 (2026), 971–1028, and II, Inventiones mathematicae 244 (2025), 455–530, state the headline targets; venues verified from the arXiv journal reference and DOI of I and the Crossref record of II's DOI. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report could not be made by the automatic checks, so the kinds the pull request's record file gives were not checked beyond the three entries for this roadmap that the description names.
- The description's entries for the other roadmap folders were read only where they name this roadmap; each has a review of its own.
- Whether S in §12.3 contains the cuspidal discs: the README does not say, and the supplier section allows both (C01).
- The links of the generated `STATUS.md` and `PROGRESS.md` to library declarations were not opened; those files are generated on `main` and are not the pull request's text.

## Source issues

- none

## For the human reviewers

- Two results are conditional on inputs no roadmap or cited source proves: the type theorem §6.4 and its consumers (Layers 11–12) on the arbitrary-field de Rham criterion of the Conventions; §12.4 on basic Hodge-type uniformization, attributed by HKII footnote 7 to Daniels–van Hoften–Kim–Zhang.
