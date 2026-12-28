# Review of CrystallineLocalGlobalCompatibilityCM (pull request #4629 at 5ec944d)
**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `ff00df2`: the folder is unchanged, and this round read the pull request's title and description against the folder's change from the merge base. The description's entry for this folder, its general sentence on section citations and its counts of changed files hold at this head, and every supplier section the changed passages cite resolves and states what is used. Accepted with no finding, no small correction and no format note; the standing facts for a human are in the last section.

## Previous findings

- The previous review, of `ff00df2`, carried no finding (no R01), no small correction and no format note.

## Verified sound

| Statement (cited by the text the pull request changed) | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| §4.4a: `r_ι(π)=⊕_i⊕_{j=0}^{b_i−1} r_i⊗ε_p^{−n−j}` has rank `2n` when `2n=Σ a_i b_i`, `r_i` of rank `a_i` | `n=2`: `(a,b)=(4,1)`, `(2,2)`, `(1,4)`, `(1,1)+(3,1)` | `(4,1)`: 4. `(2,2)`: 2·2 = 4. `(1,4)`: 4·1 = 4. `(1,1)+(3,1)`: 1+3 = 4. Each equals `2n=4`; twists `−2−j`, `j<b_i`, distinct within a constituent | Agrees; none |
| §4.4a: labelled Hodge multiset `{λ̃_{τ,i}+2n−i : 1≤i≤2n}` | `n=1`, `λ̃=(0,0)`; `n=2`, `λ̃=(0,0,0,0)`; `n=1`, `λ̃=(1,0)` | `{1,0}`; `{3,2,1,0}`; `{2,0}`: `2n` distinct values each time, as a regular weight of rank `2n` requires | Agrees; none |

The rows for untouched statements stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section of the folder changed since `ff00df2`) | — | — | — | the rows below are the citations the pull request changed against its merge base, resolved again at this head |
| 4.4a | AutomorphicGaloisRepresentationsPartII §AG2.2.4 | yes, "Galois assembly for discrete unitary transfer" | yes: `DiscreteAssembly`, rank `Σ m_i n_i = 2n`, good polynomial, continuity, independence of representatives | — |
| 4.4a | AutomorphicGaloisRepresentationsPartII §AG2.3.1 | yes, "Arbitrary regular conjugate-self-dual existence" | yes | — |
| 4.4a, 4.5 | AutomorphicGaloisRepresentationsPartII §AG2.6.3 | yes, "Polarized admissibility at the coefficient prime" | yes: target `polarizedCoefficientPrimeAdmissibility` | — |
| 4.4a (prose) | AutomorphicGaloisRepresentationsPartII §AG2.6.6 | yes, "The extremely regular irreducibility input" | yes: an input, not a theorem, as §4.4a says | — |
| 7.7 | AutomorphicGaloisRepresentationsPartII §AG2.4.1 | yes, "HLTT existence over arbitrary CM and totally real fields" | yes | — |
| Scope (prose) | AutomorphicGaloisRepresentationsPartII §AG2.6.26 | yes, "Nonselfdual spherical and Iwahori admissibility" | yes: it states the target `allCMCrystallineIwahoriAdmissibility` | — |
| 4.4a | SmoothRepresentationsOfLocalGroups §SR.3.4 | yes, "The split Iwahori block and nonsplit components" | yes: holds the Iwahori block and the target *steinberg* | — |
| 4.4a | SmoothRepresentationsOfLocalGroups §SR.5.2 | yes, "Integral blocks, Whittaker projectives and families" | yes: holds *segment-representations* (`Z(Δ)`, `L(Δ)`) and *stable-operator* | — |

- Change since `ff00df2`: none in the folder; neither AutomorphicGaloisRepresentationsPartII nor SmoothRepresentationsOfLocalGroups changed since `ff00df2` either. Against the merge base `b25317f` the folder's change is the README alone, 26 lines (14 insertions, 12 deletions); 10 layers at the merge base, 10 at the head; no heading or Lean declaration removed or added.
- The pull request's text against this head. The entry "§4.4a cites SmoothRepresentationsOfLocalGroups §§SR.3.4 and SR.5.2 for the Steinberg and generalized Steinberg representations … one correction" holds (README, the *Needs:* paragraph of §4.4a, the Dependencies of Layer 4 and the contract paragraph for SR.3.4 and SR.5.2). The narrowing of AG2.2, AG2.3, AG2.4 and AG2.6 to §§AG2.2.4, AG2.3.1, AG2.4.1, AG2.6.3, AG2.6.6 and AG2.6.26 falls under the sentence "Citations elsewhere of a single section's title or object name that section". "Against `main` this pull request changes 91 READMEs and 15 `Suggested.lean` files and adds the classification file": counted, 91 and 15, and one file under `goals/fingerprint-changes/`. The title holds for this folder in that no layer of it is divided and the description says which folders have only citation changes or one correction. No section, headline or declaration of this folder is removed and no supplier is added or dropped, so nothing is left unstated.
- Changes outside the folder: every path changed against `main` lies in a roadmap folder named as the pull request's own or is its fingerprint-change record.
- Core key: `topic = "math.NT"`, `core = true`; right for this roadmap.
- Sources: no locator changed; the seeded sample lies wholly in untouched text and was not rechecked.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CrystallineLocalGlobalCompatibilityCM/Suggested.lean` gives one warning, `declaration uses sorry` (line 64).
- Automatic checks: all passed; the note on a bare `import Mathlib` is form and no remark. Dependency check: `depcheck: 179 roadmaps, 1082 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Overlap check: read PotentialAutomorphyInfrastructure, PotentialAutomorphyInfrastructurePartII, EllipticCurveModularityImaginaryQuadraticPartII where they name this roadmap or its subject; nothing shared in the passages the pull request changed (the first lists this roadmap as a consumer, the third builds on its §9.3). One other open pull request changes this folder and merges cleanly with this one; no id this README cites is dropped; the ids this pull request and others both add (AdicSpacesPartII §R0.23, ReductiveGroups §3A.8, SchemeAndStackFoundations §§0.32–0.34) are not cited by this folder.
- Filed text: none found.

Source independence: 0 passages compared with 0 sources, changed passages only (no line of the folder changed), none shared; largest share CN, 97 of 98 locator paragraphs; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 0–7 give Caraiani–Newton's local–global compatibility at p over CM fields (CN, arXiv:2301.10509, Theorem 4.2.15 and Corollary 4.2.16), Layers 8–9 their potentially Barsotti–Tate lifting theorem, used by EllipticCurveModularityImaginaryQuadratic; rests on the README's summary and scope section.

Scope: mainstream mathematics — number theory. Headlines: Caraiani–Newton, arXiv:2301.10509 (preprint; no journal reference shown, v4 marked "accepted version"), counted with Allen et al., Annals of Mathematics 197 (2023), 897–1113, verified on the journal's page, which states the notions used. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made (the head conflicts with the branch it merges into), so the kinds the pull request's record file gives were not checked.
- CN, ACC+, HLTT and the other sources were not reopened: no locator changed since the previous review.
- The description's entries for the other folders of this pull request were not checked here; each folder has a review of its own. The generated merge-order block was not checked.

## Source issues

- none

## For the human reviewers

- **Naming.** README line 1 titles this roadmap "potential automorphy over CM fields, Part II"; PotentialAutomorphyInfrastructurePartII, on main, is the Part II of PotentialAutomorphyInfrastructure.
- **Source status.** 97 of the 98 locator paragraphs cite one arXiv preprint (CN, arXiv:2301.10509). The README pins its numbering to v3; the arXiv page now shows a v4, marked "accepted version", with no journal reference.
- **Not tested.** The arrangement of the layers against CN's table of contents was not compared this round, because no layer changed.
