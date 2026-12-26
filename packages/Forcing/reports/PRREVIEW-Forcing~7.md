# Review of Forcing (pull request #7280 at e177323)
**Verdict:** accepted

**Summary.** Accepted: the added library references correctly record the canonical-name results and the set-theoretic language and axioms at the pin. Both previous small corrections are repaired; no blocking finding remains. There are no small corrections and two carried format notes, neither blocking; nothing new requires a human decision.

## N01 — The numbered sections still rely on layer-wide dependencies

In `TauCetiRoadmap/Forcing/README.md`, the 62 sections have no individual `*Needs:*` paragraphs. As previously noted, section-specific inputs would let sections with different prerequisites be scheduled separately.

## N02 — Layer-wide Checks still fall under the last numbered section

In `TauCetiRoadmap/Forcing/README.md`, the Checks following, for example, §0.6 describe the whole layer. A separate Checks heading would distinguish their scope, if desired.

## Deferred findings

- D01 — stands

## Previous findings

The previous report had no findings numbered R.

- C01 — repaired: the description now names the 62 headings, the Layer 8 numbering, and the nine strengthened closing sections.
- C02 — repaired: §§3.3 and 4.1 now carry `*In Tau Ceti:*` lines naming seven and thirteen pinned declarations respectively.
- N01 — not repaired: sections retain layer-wide Dependencies without individual needs paragraphs; carried as N01.
- N02 — not repaired: layer-wide Checks remain under the last numbered sections; carried as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §3.3 canonical names and reflection | `x = ∅`, `y = {∅}`, coefficients `Prop` | equality: false; membership: true; corresponding ground equality false and membership true | matches both reflection declarations | references only |
| §3.3 nontriviality restriction | same sets, one-element coefficient algebra | equality value = top although `∅ ≠ {∅}` | `[Nontrivial B]` excludes this case | none |
| §3.3 two-valued agreement | empty name and singleton name with child weight false | both valuations = ∅; Boolean equality = true; membership = false | agrees with equivalence and membership of valuations | references only |
| §3.3 Δ₀ absoluteness | canonical names of `0,1`; `∃y∈x, y=y` | at `x=0`: bottom/false; at `x=1`: top/true | closed parameter family `{0,1}` meets the cited theorem's hypotheses | references only |
| §4.1 inherited structure and ZFC sentences | inherited membership on `M={∅}` | membership false; Extensionality true; Empty Set true; Pairing false; Infinity false; ZFC false | structure does not assert that every transitive carrier models ZFC | references only |

The rows for untouched statements stand as in the previous review, of `10d2611`.

- Added references: all 20 declarations opened in six pinned Tau Ceti modules: `ModelTheory/SetTheory.lean:37`, `ModelTheory/SetTheory/ZFC.lean:92`, `ModelTheory/SetTheory/ZFSet.lean:118`, `ModelTheory/SetTheory/DeltaZero.lean:147`, `SetTheory/Forcing/BName/Check.lean:84`, and `SetTheory/Forcing/BName/DeltaZero.lean:179` (each path under `TauCeti/`).
- Seeded sample: §3.3 is the only sampled section changed; its seven new references checked. No literary locator was added or changed, and no mathematical statement or Lean declaration changed.
- Fingerprints: §§3.3 and 4.1 correctly remain editorial: the new lines name implementations without changing requirements. The remaining classifications stand as reviewed at `10d2611`; no unit is unclassified.
- Record and scope: no layer, section, target or source added or removed since the previous review; the PR's change against its merge base affects only this README in this folder. The generated status/progress changes came from main. No changes outside the PR's named folders and fingerprint record.
- Automatic gates at this head all passed, including the targeted build and supplier-gap check. Independent elaboration of `TauCetiRoadmap/Forcing/Suggested.lean` passed with 20 `sorry` warnings only; no declaration changed. The three flagged omitted preorder binders concern valuation/relabeling, whose bodies use only labels and set membership.
- Dependency output: `depcheck: 142 roadmaps, 698 edges, 0 problem(s)`. Section output: `sections: 0 finding(s) against a13636c29e86 (CYCLE, UNRESOLVED and HELD block)`; 62 non-blocking NO-NEEDS lines, one for every numbered section (N01).
- PR description checked against the head: the Forcing paragraph accurately describes the headings, closing Checks and both new library-reference lines. Metadata retains `topic = "math.LO"` and `core = true`.
- Filed text: none found.

Overlap check: read TransitiveModelsAndAbsoluteness and MeasurableCardinalsAndUltrapowers on main; the former assigns the language, axioms and bounded absoluteness to Forcing, and the latter excludes forcing. The previous comparison with AdmissibleSets, ConstructibleUniverse, FineStructureOfL, ZeroSharpAndTheCoveringLemma, BooleanAlgebrasAndStoneDuality and InfinitaryLogic stands: this change adds no object. The open-roadmap search finds the two new reference-bearing sections here. The overlap report records no dropped cited id and a clean merge with #6810; the description already specifies rebasing whichever shared-folder change merges second.

Source independence: changed passages only; two identifier lists compared with six pinned library files, with no copied expository prose or reused source material. No literary passage or locator changed. Largest locator share remains Karagila, 21 of about 43, as recorded previously; no layer added, removed or reordered, so arrangement was not rechecked.

Research link: the forcing theorem, ZFC preservation and the Cohen model of ¬CH are the base of independence proofs (Kunen 2011; Jech 2003); Layers 3 and 6 are the setting of Hamkins–Seabold (2012) and of the Han–van Doorn (2019) formalisation; rests on the README's references.

Scope: mainstream mathematics — the change adds no target or source (its 62 headings title existing items). Its headline targets are textbook theorems in Jech, *Set Theory* (Springer Monographs in Mathematics, 2003; Crossref), formalised by Han–van Doorn (LIPIcs 141, ITP 2019; DataCite).

## Not verifiable

- No new verification gap. Literary-source limitations recorded at `10d2611` remain outside the changed passages; no new source text was needed for these identifier lists.

## Source issues

- none

## For the human reviewers

- none
