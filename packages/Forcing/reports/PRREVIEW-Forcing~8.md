# Review of Forcing (pull request #7280 at 61292a5)
**Verdict:** needs changes

**Summary.** The Forcing specification and Lean signatures are unchanged since the accepted review, and no new mathematical finding arises. Changes are needed because the pull request now also modifies two unrelated generated goal catalogues. There are no small corrections and two carried format notes; nothing new requires a human decision.

## R01 (P2) — The pull request changes two goal catalogues outside its roadmap corrections

The merge would also change fingerprints and dependency lists for unrelated roadmap work. In `goals/GRH-items.md`, line 111 changes the fingerprint and dependencies of `AbelianSchemesAndArithmeticModuli.A4.1`; in `goals/LMFDB-items.md`, line 246 changes the fingerprint of `ProfiniteCohomology.0.1`. These are examples of 198 insertions/197 deletions and 59 insertions/59 deletions respectively, visible with `git diff origin/main...HEAD -- goals/GRH-items.md goals/LMFDB-items.md`. Both differences also exist against the merge commit's main parent, `4d6c8b4`, so they are not merely files inherited unchanged from that parent. Neither catalogue is a supplier addition or the pull request's fingerprint-change record. Remove these two files' differences from this pull request, retaining the main parent's versions.

## N01 — The numbered sections still rely on layer-wide dependencies

In `TauCetiRoadmap/Forcing/README.md`, the 62 sections have no individual `*Needs:*` paragraphs. As previously noted, section-specific inputs would let sections with different prerequisites be scheduled separately.

## N02 — Layer-wide Checks still fall under the last numbered section

In `TauCetiRoadmap/Forcing/README.md`, the Checks following, for example, §0.6 describe the whole layer. A separate Checks heading would distinguish their scope, if desired.

## Deferred findings

- D01 — stands

## Previous findings

The previous report had no findings numbered R and no outstanding small corrections.

- N01 — not repaired: all 62 numbered sections retain layer-wide Dependencies without individual needs paragraphs; carried as N01.
- N02 — not repaired: layer-wide Checks remain under the last numbered sections; carried as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §4.6 truth lemma, mentioned in the refreshed status | One-condition forcing over a transitive ZFC ground; canonical names of ∅ and {∅} | M[G] = M; ∅ ∈ {∅}: true, forced: true; {∅} ∈ ∅: false, forced: false | Both directions agree | No specification change |

The rows for untouched statements stand as in the previous review, of `e177323`.

- Incremental scope: 47 changed lines, all in generated `PROGRESS.md` and `STATUS.md`, inherited unchanged from the merge base; zero changed README passages, Lean declarations, sources or sampled locators. None of the 15 seeded targets needs renewed source verification.
- Record and fingerprints: all ten layers and their items remain; 62 Forcing classifications read correctly (53 editorial, nine strengthened). The README is byte-for-byte unchanged since `e177323`, so the previously reviewed classifications stand.
- Automatic checks: the targeted build, dependency, section and supplier-gap checks passed; the only failed check concerns the two outside files in R01. No failed check was set aside.
- Independent elaboration of `TauCetiRoadmap/Forcing/Suggested.lean` passed with 20 `sorry` warnings only. Library pins and all signatures are unchanged; the three reported omitted preorder binders still concern operations using only labels and membership.
- Dependency output: `depcheck: 159 roadmaps, 1041 edges, 0 problem(s)`. Section output: `sections: 0 finding(s) against 4d6c8b43c618 (CYCLE, UNRESOLVED and HELD block)`; 62 non-blocking NO-NEEDS lines, one per numbered section (N01).
- Supplier citation: VonNeumannAlgebras Layer 2, the paragraph following V2.RectangularL2, still supplies the finite-measure quotient at README line 660; Forcing retains ownership of its complete Boolean structure and ccc. No changed section introduces a supplier citation.
- PR description: its Forcing paragraph still accurately describes all 62 added headings, Layer 8 numbering, nine strengthened closing sections and the two implementation-reference lines. Metadata remains `topic = "math.LO"`, `core = true`.
- Filed text: none found.

Overlap check: reread TransitiveModelsAndAbsoluteness and MeasurableCardinalsAndUltrapowers on main; Forcing owns the set-language, axioms and set-based bounded absoluteness, while the former owns the class theory and the latter excludes forcing. The prior scope comparison with AdmissibleSets, ConstructibleUniverse, FineStructureOfL, ZeroSharpAndTheCoveringLemma, BooleanAlgebrasAndStoneDuality and InfinitaryLogic stands: no object was added. The open-roadmap search confirms the existing boundaries; no dropped cited id is reported, and #6810 still merges cleanly.

Source independence: changed passages only; zero changed specification passages and zero new source comparisons. The progress/status refresh is inherited from main. Largest locator share remains Karagila, 21 of about 43, as recorded previously; no layer was added, removed or reordered, so the previous arrangement comparison stands.

Research link: the forcing theorem, ZFC preservation and the Cohen model of ¬CH are the base of independence proofs (Kunen 2011; Jech 2003); Layers 3 and 6 are the setting of Hamkins–Seabold (2012) and of the Han–van Doorn (2019) formalisation; rests on the README's references.

Scope: mainstream mathematics — the change adds no target or source (its 62 headings title existing items). Its headline targets are textbook theorems in Jech, *Set Theory* (Springer Monographs in Mathematics, 2003; Crossref), formalised by Han–van Doorn (LIPIcs 141, ITP 2019; DataCite).

## Not verifiable

- No new verification gap in the reviewed specification. The literary-source limitations carried by the previous review remain outside this incremental change; no new source text was needed.

## Source issues

- none

## For the human reviewers

- none
