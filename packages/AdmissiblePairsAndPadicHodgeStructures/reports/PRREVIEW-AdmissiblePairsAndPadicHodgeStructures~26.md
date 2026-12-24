# Review of AdmissiblePairsAndPadicHodgeStructures (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review: since `7bbc75a` the folder changed by one line, `core = true` in `metadata.toml`, which a merge of `main` brought in and which is right for a roadmap in p-adic Hodge theory. The README and `Suggested.lean` are unchanged, and the pull request's title and description still agree with this head. There is no finding and no small correction; two format notes are carried and do not block; one fact is put to the human reviewers.

## N01 — Untouched text: sources are still cited by line numbers of a text extraction

"HKII line 2577; HKI line 2167" under §3.3 and "HKI line 1925" under §2.7 stand beside theorem and printed-page locators and can be deleted; 112 lines of `TauCetiRoadmap/AdmissiblePairsAndPadicHodgeStructures/README.md`, the References entries included, carry such a reference. A reader holding the arXiv text cannot use them.

## N02 — ReductiveGroups 3A.8 is added by two open pull requests

#2450 adds a different 3A.8 at the end of the same layer; the second to merge renumbers its addition and its citations (here: §5.2, Layer 5's Dependencies, Scope and ownership, the contract for ReductiveGroups). The description says so in its ReductiveGroups entry.

## Questions for the author

- Carried, §12.3 being unchanged: "every classical fibre of V=Λ[1/p] is the rational Tate module of the étale quotient … of an elliptic curve with good ordinary reduction" — does S contain the cusps? The conclusion needs one de Rham classical point only, so "every" could read "a". The README does not say whether S is the open or the compactified ordinary locus.

## Previous findings

The review of `7bbc75a` had no finding (no R-numbered point) and no small correction. Its other remarks:

- N01 (extraction line numbers) — not repaired, untouched text: carried as N01.
- N02 (two adders of ReductiveGroups 3A.8) — unchanged: carried as N02.

## Verified sound

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| The `core` key of `metadata.toml` (the one changed line) | topic `math.NT`; what the layers build: admissible pairs, p-adic Hodge structures, period maps | number theory is a core area; the file reads `topic = "math.NT"`, `core = true`; `main` has the same two lines | Agrees: the key is set, is not `core = false`, and equals `main`'s file |
| ReductiveGroups §3.6 (`ker(Ad) = Z(G)`, G connected, characteristic zero), which the description names and §1.1 cites | `GL₂` over `Q_p`; `O₂` | `GL₂`: kernel = scalars = centre. `O₂`: kernel `SO₂`, centre `{±1}`, so connectedness is needed and is stated | Agrees; heading "3.6 The kernel of the adjoint representation" is at this head |

The diff changes no statement; rows for untouched statements stand as in the previous review, of `7bbc75a`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.1 (unchanged; named by the description) | ReductiveGroups §3.6 | yes, heading "3.6 The kernel of the adjoint representation" at this head | yes, as in the previous review | — |
| §3.3 (unchanged) | PadicHodgeTheory §4.7 | yes, heading "4.7 Open image over a field with algebraically closed residue field" | yes, as in the previous review | — |
| §5.2 (unchanged) | ReductiveGroups §3A.8 | yes, bold label "3A.8 Vector stabilizers and quasi-affine homogeneous spaces" | yes, as in the previous review | see N02 |

- Change since `7bbc75a`: one line, in `TauCetiRoadmap/AdmissiblePairsAndPadicHodgeStructures/metadata.toml`; it entered with the merge of `main` of 2026-12-22 and the file now equals `main`'s. README and `Suggested.lean`: 0 lines changed.
- Pull request text against this head: the paragraph on this roadmap, the ReductiveGroups and PadicHodgeTheory entries and the closing counts read again. "changes 91 READMEs and 15 `Suggested.lean` files and adds the classification file": 91 README files and 15 `Suggested.lean` files differ from the merge base `b25317f`, and one file under `goals/fingerprint-changes/` is added. The record marks this roadmap's §§2.7, 4.2 and 12.3 `strengthened`, as the description's entry does. The description does not mention the `core` key, which is `main`'s change and not the pull request's.
- Against the merge base: 13 layers kept, none retitled; one heading removed (the contract for IgusaVarietiesAndTorsionConcentration, which the description states); `Suggested.lean` declares nothing and differs in one docstring line.
- Source locators checked against the text: 0 new; no passage of the README changed. Seeded sample: no sampled target lies in a changed passage; all stand as in earlier reviews.
- Automatic checks at this head: all passed. Dependency check: `depcheck: 109 roadmaps, 516 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdmissiblePairsAndPadicHodgeStructures/Suggested.lean` exits 0 with no output; it declares nothing, so there is no one-tactic probe and no `#check` comparison.
- Filed text: none found.

Overlap check: read BunGAndNewtonStrata, HeckeStacksAndLocalShtukas, PadicHodgeTheoryPartII; nothing shared. The first two supply this roadmap; the "admissible pairs" of PadicHodgeTheoryPartII are `(b,μ)` pairs, a different object. No other open pull request changes this folder.

Source independence: changed passages only; no passage of the README or the Lean file changed since `7bbc75a`, so 0 passages compared with 0 sources; largest share of locators HKII; the arrangement was not compared, since no layer is added, removed or reordered.

Research link: the roadmap plans Howe–Klevdal, Admissible pairs and p-adic Hodge structures I and II (2023): the two-lattice CM criterion and transcendence of the de Rham lattice (I), and the bi-analytic Ax–Lindemann theorem (II). Rests on the README's summary and its HKI and HKII citations.

Scope: mainstream mathematics — Howe–Klevdal I, Algebra & Number Theory 20 (2026), 971–1028, and II, Inventiones mathematicae 244 (2025), 455–530, state the headline targets; venues verified from the arXiv journal reference and DOI of I and the Crossref record of II's DOI. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report could not be made by the automatic checks, so the kinds the pull request's record file gives were not checked beyond the three entries for this roadmap that the description names.
- The description's entries for the other roadmap folders were read only where they name this roadmap (PadicHodgeTheory, ReductiveGroups); each has a review of its own.

## Source issues

- none

## For the human reviewers

- Two results are conditional on inputs no roadmap or cited source proves: the type theorem §6.4 and its consumers (Layers 11–12) on the arbitrary-field de Rham criterion of the Conventions; §12.4 on basic Hodge-type uniformization, attributed by HKII footnote 7 to Daniels–van Hoften–Kim–Zhang.
