# Review of CrystallineLocalGlobalCompatibilityCM (pull request #4629 at ff00df2)
**Verdict:** accepted

**Summary.** An incremental re-review of one changed line since `7bbc75a`: `metadata.toml` gains `core = true`, which arrives with the merge of `main` and is right for a number-theory roadmap. The README and `Suggested.lean` are unchanged; the supplier sections that §4.4a cites were resolved again at this head, since the merge changed their READMEs, and the description's entry for this folder holds. Accepted with no finding, no small correction and no format note; nothing new is left for a human beyond the standing facts in the last section.

## Previous findings

- The previous review, of `7bbc75a`, carried no finding (no R01), no small correction and no format note.

## Verified sound

| Statement (cited by the changed text or the description's entry) | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| §4.4a: `r_ι(π)=⊕_i⊕_{j=0}^{b_i−1} r_i⊗ε_p^{−n−j}` has rank `2n` when `2n=Σ a_i b_i`, `r_i` of rank `a_i` | `n=3`: `(a,b)=(2,3)`, `(3,2)`, `(1,2)+(2,2)`, `(6,1)` | `(2,3)`: 3 copies of rank 2 = 6. `(3,2)`: 2·3 = 6. `(1,2)+(2,2)`: 2+4 = 6. `(6,1)`: 6. Each equals `2n=6`; twists `−3−j`, `j<b_i`, distinct | Agrees; none |
| §4.4a, third Check: the all-CM route for a rank-four constituent needs `ExtremelyRegularIrreducibility m` for "all seven ranks 2 through 8" | `a_i=4`; control `a_i=2` | Stated range `2≤m≤2a_i`: `a_i=4` gives `m=2,…,8`, 7 values; `a_i=2` gives `m=2,3,4`, 3 values | Agrees with "seven"; none |

The rows for untouched statements stand as in the previous review, of `7bbc75a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section of the folder changed since `7bbc75a`) | — | — | — | the suppliers' READMEs changed with the merge of `main`, so §4.4a's citations were resolved again at this head |
| 4.4a | AutomorphicGaloisRepresentationsPartII §AG2.2.4 | yes, "Galois assembly for discrete unitary transfer" | yes: `DiscreteAssembly`, rank `Σ m_i n_i = 2n` | — |
| 4.4a | AutomorphicGaloisRepresentationsPartII §AG2.3.1 | yes, "Arbitrary regular conjugate-self-dual existence" | yes: any CM `F`, regular algebraic conjugate-self-dual cuspidal | — |
| 4.4a, 4.5 | AutomorphicGaloisRepresentationsPartII §AG2.6.3 | yes, "Polarized admissibility at the coefficient prime" | yes: de Rham with labelled weights; semistable and full WD comparison in the Iwahori case | — |
| 4.4a (prose) | AutomorphicGaloisRepresentationsPartII §AG2.6.6 | yes, "The extremely regular irreducibility input" | yes: stated there as a proposition taken as hypothesis, as §4.4a says | — |
| 4.4a | SmoothRepresentationsOfLocalGroups §SR.3.4 | yes, "The split Iwahori block and nonsplit components" | yes: Iwahori block equivalence and the Steinberg representation | — |
| 4.4a | SmoothRepresentationsOfLocalGroups §SR.5.2 | yes, "Integral blocks, Whittaker projectives and families" | yes: holds the segments, `Z(Δ)` and the generalized Steinberg `L(Δ)`, generic; also the stable-operator target of §1.3 | — |

- Change since `7bbc75a`: 1 line, `core = true` in `metadata.toml`; `main` has the same file, so the line is `main`'s, brought by the merge. Against the merge base `b25317f` the folder's change is the README alone, 26 lines (14 insertions, 12 deletions), as at the previous head; 10 layers at the merge base, 10 at the head; no heading or Lean declaration removed or added.
- Core key: `topic = "math.NT"`, `core = true`; the roadmap builds Galois representations of automorphic forms over CM fields, number theory, so the key is right.
- The pull request's text against this head: its entry for this folder ("§4.4a cites SmoothRepresentationsOfLocalGroups §§SR.3.4 and SR.5.2 for the Steinberg and generalized Steinberg representations … one correction") holds at README lines 852 and 1683; the section citations of AutomorphicGaloisRepresentationsPartII fall under its general sentence on citations of a single section's object. The title holds for this folder (no layer of it is divided). The key in `metadata.toml` is not a change of the pull request against its merge base and needs no mention.
- Changes outside the folder: every path changed against `main` lies in a roadmap folder named as the pull request's own or is its fingerprint-change record.
- Sources: no locator changed; the seeded sample lies wholly in untouched text and was not rechecked.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CrystallineLocalGlobalCompatibilityCM/Suggested.lean` gives one warning, `declaration uses sorry` (line 64).
- Automatic checks: all passed; the note on a bare `import Mathlib` is form and no remark. Dependency check: `depcheck: 110 roadmaps, 517 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Overlap check: read PotentialAutomorphyInfrastructure, PotentialAutomorphyInfrastructurePartII, AutomorphyLiftingBeyondTaylorWiles; nothing shared. No other open pull request changes this folder; no id this README cites is dropped; the ids this pull request and others both add (ReductiveGroups §3A.8, SchemeAndStackFoundations §§0.32–0.34) are not cited by this folder.
- Filed text: none found.

Source independence: 0 passages compared with 0 sources, changed passages only (the change is one key of `metadata.toml`), none shared; largest share CN, 97 of 98 locator paragraphs; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 0–7 give Caraiani–Newton's local–global compatibility at p over CM fields (CN, arXiv:2301.10509, Theorem 4.2.15 and Corollary 4.2.16), Layers 8–9 their potentially Barsotti–Tate lifting theorem, used by EllipticCurveModularityImaginaryQuadratic; rests on the README's summary and scope section.

Scope: mainstream mathematics — number theory. Headlines: Caraiani–Newton, arXiv:2301.10509 (preprint; no journal reference shown, v4 marked "accepted version"), counted with Allen et al., Annals of Mathematics 197 (2023), 897–1113, verified on the journal's page, which states the notions used. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds the pull request's record file gives were not checked.
- CN, ACC+, HLTT and the other sources were not reopened: no locator changed since the previous review.
- The description's entries for the other folders of this pull request, and its counts over all folders, were not checked here; each folder has a review of its own.

## Source issues

- none

## For the human reviewers

- **Naming.** README line 1 titles this roadmap "potential automorphy over CM fields, Part II"; PotentialAutomorphyInfrastructurePartII, on main, is the Part II of PotentialAutomorphyInfrastructure.
- **Source status.** 97 of the 98 locator paragraphs cite one arXiv preprint (CN, arXiv:2301.10509). The README pins its numbering to v3; the arXiv page now shows a v4, marked "accepted version", with no journal reference.
- **Not tested.** The arrangement of the layers against CN's table of contents was not compared this round, because no layer changed.
