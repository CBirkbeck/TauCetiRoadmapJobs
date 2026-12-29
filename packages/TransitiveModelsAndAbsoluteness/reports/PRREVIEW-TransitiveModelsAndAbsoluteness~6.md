# Review of TransitiveModelsAndAbsoluteness (pull request #7280 at 89e4dea)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the accepted review of e177323, and the title and description accurately describe its corrections. No blocking finding remains; one small correction and one format note carry forward. The previous limitation on access to the principal source remains for human reviewers.

## C01 — Untouched text: README Scope and ownership, lines 861–864, points bounded formulas to the wrong Forcing section

The pointer sends readers to the inherited membership structure and ZFC axioms instead of the bounded fragment. In TauCetiRoadmap/Forcing/README.md, §3.3, lines 273–281, defines that fragment; §4.1, lines 326–332, supplies the structure and axioms. In a separate change to this untouched sentence, distinguish Forcing §3.3 from §4.1.

## N01 — The list of absolute notions in §1.3 still lacks a precise source locator

In TauCetiRoadmap/TransitiveModelsAndAbsoluteness/README.md, lines 316–336, a lemma or page locator would let readers verify the list. The source text remains unavailable.

## Previous findings

The previous report had no R findings.

- C01 — not repaired: Scope and ownership still assigns bounded formulas to Forcing Layer 4, item 1; carried as C01, for a separate change to untouched text.
- N01 — not repaired: §1.3 still gives no precise source locator for its list; carried as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §5.1 function preservation, cited in the PR description | Inclusion V_ω → V; constant f : 2 → 1 | dom(j f) = 2 = j(2); ran(j f) = 1 = j(1); (j f)(j 0) = 0 = j(f 0) | agrees; domain and range belong to V_ω | description checked; statement unchanged |
| §1.3 singleton formula, N01 | x = 1; y = {1}, then y = {0,1} | Bounded condition x ∈ y ∧ ∀ t ∈ y, t = x: true/false; equality y = {x}: true/false | agrees | locator note only |

Other untouched statement rows stand as in the previous review of e177323.

- Incremental scope: 0 changed folder lines, 0 changed targets or sources; the seeded sample has no changed passage to recheck, and 0 new source locators were certified.
- PR text: three described repairs match §§1.3, 5.1 and 5.2 and the strengthened §2.4; all six layers and section ids remain, with no Lean declaration or supplier added or removed in this folder.
- Record: all 29 folder fingerprint entries are unchanged since e177323; the current check reads 25 editorial and four strengthened, with no unclassified transition. Metadata retains core = true.
- Outside scope: the base-to-head diff contains 22 files in the 16 authorized roadmap folders and the authorized fingerprint record, with no other PR-owned change.
- Citations: Forcing §§3.3 and 4.1 and HanfNumbers §§0.1–0.4 were reopened; MeasurableCardinalsAndUltrapowers still assigns general collapse and critical points here. Three pinned declarations reopened: TauCeti/ModelTheory/SetTheory/Pair.lean:64 and Ordinal.lean:69, 73.
- Automatic checks: every supplied head check passed, including the targeted build and supplier-gap check; none set aside. Rerun output: depcheck: 168 roadmaps, 1147 edges, 0 problem(s); sections: 0 finding(s) against 4d6c8b43c618 (CYCLE, UNRESOLVED and HELD block).
- Elaboration: lake env lean exits 0 with 34 sorry warnings only; a separate copy successfully checks all 48 declaration signatures. Their explicit transitivity, model, cardinal and small-predecessor hypotheses remain in the elaborated types; no signature changed.
- Filed text: none found.

Overlap check: the previous audit of ConstructibleUniverse, FineStructureOfL, ZeroSharpAndTheCoveringLemma, WeaklyCompactCardinals, MeasurableCardinalsAndUltrapowers, HanfNumbers and Forcing stands. This round reopened the last three boundaries and the same-folder text of #6810; no changed ownership or dropped cited id requires a new audit. General collapse and embeddings remain here, forcing syntax in Forcing, ultrapowers in MeasurableCardinalsAndUltrapowers, partition calculus in HanfNumbers, and constructibility, fine structure and sharps in their respective roadmaps. The reported #6810 overlap merges cleanly.

Source independence: changed passages only; 0 changed roadmap passages and 0 new source comparisons. The largest share remains Jech, 7 of 15 locators, as recorded previously. No layer was added, removed or reordered; the previous limitation on checking Jech's wording and contents remains.

Research link: Layers 4–5 (collapse, critical points, embeddings of the universe, direct limits) are the tools of the theory of measurable cardinals and ultrapowers after Scott (Kanamori–Magidor 1978, §§2, 17); Layers 0–2 are the transitive-model theory (Jech 2003, Chapter 12) used by forcing. Rests on the README's summary and references.

Scope: mainstream mathematics — the headline targets are textbook theorems of Jech, Set Theory (Springer Monographs in Mathematics, 2003), Kanamori, The Higher Infinite (Springer, 2nd ed., 2009) and Kanamori–Magidor (Lecture Notes in Mathematics 669, Springer, 1978); for each, the sources service confirmed Springer's DOI prefix, but the pages are paywalled. The change only corrects.

## Not verifiable

- Jech (2003), Kanamori (2009), Kanamori–Magidor (1978) and Schindler (2014): the previous review found only paywalled Springer pages; no new legal text was supplied. Textbook wording and exact locators remain uncertified.

## Source issues

- none

## For the human reviewers

- Not tested: Jech, *Set Theory* (2003), carries 7 of the 15 locators and is paywalled; neither its text nor its table of contents was read, so the wording of the changed passages was not compared with it.
