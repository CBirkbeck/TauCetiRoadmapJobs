# Review of CrystallineLocalGlobalCompatibilityCM (pull request #4629 at 7bbc75a)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `d6ad8f0`, so this round reads the pull request's title and description against this head. The description now carries an entry for this folder, which repairs the previous small correction; I checked each of its clauses against the folder's change from the merge base and each holds. Accepted with no finding, no small correction and no format note; nothing new is left for a human beyond the standing facts in the last section.

## Previous findings

- The previous review, of `d6ad8f0`, carried no finding (no R01).
- Its small correction C01 (the description has no entry for this folder) — repaired: the description now reads "CrystallineLocalGlobalCompatibilityCM: no layer is divided. Its citations of AutomorphicGaloisRepresentationsPartII Layers AG2.2, AG2.3, AG2.4 and AG2.6 by a single section's title or object name that section: …". The entry is true at this head, clause by clause (below).

## Verified sound

| Statement (cited by the description's entry) | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| §4.4a: `r_ι(π)=⊕_i⊕_{j=0}^{b_i−1} r_i⊗ε_p^{−n−j}` has rank `2n` when `2n=Σ a_i b_i` and `r_i` has rank `a_i` (the passage that cites §§AG2.2.4 and AG2.3.1) | `n=1`: `(a,b)=(1,2)`, `(2,1)`, `(1,1)+(1,1)`; `n=2`: `(2,2)` | `(1,2)`: two characters, twists `−1,−2`, rank 2. `(2,1)`: one summand of rank 2. `(1,1)+(1,1)`: 1+1=2. `(2,2)`: 2+2=4. Each equals `2n` | Agrees; `b_i` distinct twists per `i`; none |

The rows for untouched statements stand as in the previous review, of `d6ad8f0`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section of the folder changed since `d6ad8f0`) | — | — | — | the citations the description's entry names were resolved on main by heading: AutomorphicGaloisRepresentationsPartII §§AG2.2.4, AG2.3.1, AG2.4.1, AG2.6.3, AG2.6.6, AG2.6.26; SmoothRepresentationsOfLocalGroups §§SR.3.4, SR.5.2 |

- Change since `d6ad8f0`: 0 lines in the folder. Against the merge base `05dde72`: 26 README lines (14 insertions, 12 deletions), no heading, layer or Lean declaration removed or added; 10 layers at the merge base, 10 at the head.
- The description's entry against the head, 12 clauses, all true: §§AG2.2.4, AG2.3.1, AG2.6.3, AG2.6.6 in §4.4a (README lines 837–852); §AG2.6.3 in §4.5's *Needs:* (860) and the Dependencies of Layers 4 (868) and 7 (1285); §AG2.4.1 in §7.7's *Needs:* (1277); §AG2.6.26 in Scope and ownership (1643); §§AG2.2.4, AG2.3.1, AG2.4.1, AG2.6.3 in the supplier contract (1705, 1709); layer citations kept: AG2.2–AG2.3 (860, 868), AG2.4 (1285), AG2.5 (1547, on the *Needs:* line of item 9.7 under the heading of §9.4; 1625; 1711), AG2.2–AG2.7 (1641), AG2.6–AG2.7 (1711); §4.4a's SmoothRepresentationsOfLocalGroups citations (852), §SR.5.2 added to Layer 4's Dependencies (868), the new contract paragraph (1683). The word-level diff against the merge base shows no change the entry leaves out.
- The description's general paragraph against the head: `check_sections.py --all` gives 10 CYCLE, 702 UNRESOLVED, 70 HELD, 1420 NO-NEEDS, 10 UNSECTIONED, 1800 SLUG, as stated; `--base 05dde72` gives in 91 changed READMEs one new CYCLE (EllipticCurveModularity R29.3.2 → R28.6.2 → R29.3.2), one new UNRESOLVED (DiamondsAndVStacksPartII, AdicSpacesPartIV §R4.10) and one new NO-NEEDS (IntegralLattices 7A), as stated; merge base `05dde72`, main last merged 2026-12-16, as stated. None of these lines concerns this folder.
- Title: holds for this folder (no layer of it is divided, and the entry says so).
- Sources: no locator changed; the seeded sample lies wholly in untouched text and was not rechecked.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CrystallineLocalGlobalCompatibilityCM/Suggested.lean` gives one warning, `declaration uses sorry` (line 64).
- Automatic checks: all passed; the note on a bare `import Mathlib` is form and no remark. Dependency check: `depcheck: 50 roadmaps, 187 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 05dde72c24b2 (CYCLE, UNRESOLVED and HELD block)`.
- Overlap check: read PotentialAutomorphyInfrastructure, PotentialAutomorphyInfrastructurePartII, EllipticCurveModularityImaginaryQuadraticPartII; nothing shared. No other open pull request changes this folder; no id this README cites is dropped; the id of ReductiveGroups (§3A.8) that this pull request and another both add is not cited by this folder.

Source independence: 0 passages compared with 0 sources, changed passages only (the folder did not change since `d6ad8f0`), none shared; largest share CN, 97 of 98 locator paragraphs; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 0–7 give Caraiani–Newton's local–global compatibility at p over CM fields (CN, arXiv:2301.10509, Theorem 4.2.15 and Corollary 4.2.16), Layers 8–9 their potentially Barsotti–Tate lifting theorem, used by EllipticCurveModularityImaginaryQuadratic; rests on the README's summary and scope section.

Scope: mainstream mathematics — number theory. Headlines: Caraiani–Newton, arXiv:2301.10509 (preprint; no journal reference shown, v4 marked "accepted version"), counted with Allen et al., Annals of Mathematics 197 (2023), 897–1113, verified on the journal's page, which states the notions used. No cited author is the pull request's author.

## Not verifiable

- CN, ACC+, HLTT and the other sources were not reopened: nothing in the folder changed since the previous review.
- The journal references the README gives for AKT and the other sources beside ACC+ were not checked against their publishers' pages.
- The description's entries for the other folders of this pull request were not checked here; each has a review of its own.

## Source issues

- none

## For the human reviewers

- **Naming.** README line 1 titles this roadmap "potential automorphy over CM fields, Part II"; PotentialAutomorphyInfrastructurePartII, on main, is the Part II of PotentialAutomorphyInfrastructure.
- **Source status.** 97 of the 98 locator paragraphs cite one arXiv preprint (CN, arXiv:2301.10509). The README pins its numbering to v3; the arXiv page now shows a v4, marked "accepted version", with no journal reference.
- **Not tested.** The arrangement of the layers against CN's table of contents was not compared this round, because no layer changed.
