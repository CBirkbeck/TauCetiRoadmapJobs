# Review of BiserialAlgebras (pull request #9357 at a0a809e)
Folder: `TauCetiRoadmap/RepresentationTheory/BiserialAlgebras/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 11 lines changed since `a2f0934`; accepted. The one finding of the previous review is repaired: the `*Needs:*` line of §4.3 now names QuiverRepresentations §§1.1 and 3.2 in a form the repository's citation reader records, and the three format notes are applied. One small correction, not blocking: the new sentence in the opening Summary changes the fingerprint of every unit of the README, so the pull request's fingerprint record no longer classifies anything and must be regenerated. Three facts are left for the human reviewers, as before.

## C01 — The fingerprint record is out of date: the new Summary sentence changes the fingerprint of all 72 units, and the record's five entries now match none of them

The opening Summary is part of every unit's fingerprint, so the sentence added at line 3 ("Layer 4 also treats tree modules, almost-split sequences and brick finiteness.") moves the fingerprint of every layer, section and reference entry that `main` has. The repository's fingerprint check, run on the merge of this head with `main`, reports 72 transitions, all unclassified, and reports each of the five entries of `goals/fingerprint-changes/biserial-tree-meshes.toml` (Layer4, 4.1, 4.2, BR87, Kr91) as classifying nothing, because their `to_fp` values are those of the earlier head (for Layer 4 the record has `9eda76dcd39a`; the head gives `6dad3ced1cd4`). The description's sentences "The Layer 4 fingerprint is classified as strengthened. The inherited overview change for §§4.1 and 4.2 is editorial." describe that earlier record and do not mention the Summary change.

The repair is to regenerate the record with `tauceti-roadmap fingerprints --pr 9357 --kinds FILE` (or `python3 .github/scripts/check_fingerprint_changes.py --base main`) and classify by reading: Layer 4 is `strengthened` as before; the other 71 units change only through the Summary sentence, the Layer 4 overview or a bibliography locator, and are `editorial`. One sentence in the description should then say that the Summary gained a sentence and that every other unit is recorded as editorial for that reason.

## Previous findings

- R01 — repaired: line 194 reads "QuiverRepresentations §§1.1 and 3.2 supply the path-algebra equivalence and admissible presentations, respectively"; the citation reader now returns both QuiverRepresentations 1.1 and 3.2 for that line.
- N01 — repaired: the anchor line for the old Layer 4 heading stands directly before `## Layer 4` (line 144); the link line under §4.3 is gone.
- N02 — repaired: the Summary now says "Layer 4 also treats tree modules, almost-split sequences and brick finiteness."; the repair makes the fingerprint record stale (C01).
- N03 — repaired: the `*Needs:*` line of §4.11 reads "§§4.1–4.2, 4.7–4.8 and 4.10, together with ArtinAlgebras §4.2."

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 4.11, the stable duality formula it cites from ArtinAlgebras §4.2 (statement unchanged; `*Needs:*` line changed) | A = 𝕜[x]/(x²), X = Y = S the simple | τS = S; Hom(S,S) = 𝕜; S → A → S is zero, so the identity does not factor through an injective: stable Hom has dimension 1; Ext¹(S,S) has dimension 1 | agree; S not rigid | none |
| 4.3 descent to 𝕜Q/I, which its changed `*Needs:*` line supports (statement unchanged) | I = 0; the two cited supplier sections | 𝕜Q/I = 𝕜Q and the descent is the identity; QuiverRepresentations §1.1 gives representations ≃ modules over the path algebra, §3.2 admissible presentations | supplied | none |
| Summary sentence on Layer 4 | the three topics against the headings | tree modules §§4.3–4.4; almost-split sequences §§4.7–4.8; brick finiteness §4.12 | each is a section of Layer 4 | none |

The rows for the untouched statements stand as in the previous review, of `a2f0934`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.3 | QuiverRepresentations §1.1 | yes | yes | equivalence of representations with left modules over the path algebra |
| 4.3 | QuiverRepresentations §3.2 | yes | yes | admissible presentations; now read from the line |
| 4.11 | ArtinAlgebras §4.2 | yes | yes | the stable equivalence and the Auslander–Reiten formulas; read from the `*Needs:*` line and from the sentence after it |

- Cross-roadmap citations resolved on `main`: the headings QuiverRepresentations §§1.1 and 3.2 and ArtinAlgebras §4.2 opened. The citation reader, run on the README at this head, returns 39 supplier citations and drops none.
- Source locators: none added or changed.
- Automatic checks at this head: the targeted build passed; the dependency check gives `depcheck: 174 roadmaps, 1010 edges, 0 problem(s)`; the section check gives `sections: 0 finding(s) against 83b55e7459fb (CYCLE, UNRESOLVED and HELD block)`; the supplier-gap check passed.
- Elaboration of `Suggested.lean` (unchanged since `a2f0934`): ten `sorry` warnings, no error, no `set_option`.
- Fingerprints: 72 transitions, none classified by the record at this head (C01). No unit the record calls `editorial` requires more at this head than on `main`: 4.1 and 4.2 keep their text, and the two bibliography entries gained page locators only.
- No change outside the folder other than the record file; no roadmap on `main` links to the old Layer 4 anchor.
- Pull request text: the title and the description's account of the sections agree with this head; the two sentences on fingerprints are out of date (C01).
- Filed text: none found.

Overlap check: read QuiverRepresentations, ArtinAlgebras and SpeciesAndHereditaryArtinianRings on `main` (as in the previous review; the change adds no object); nothing shared.

Source independence: changed passages only; the changed passages are one Summary sentence, two `*Needs:*` lines and a moved anchor, which cite no source and state no mathematics of a source, so no passage was set beside a source this round; no layer added, removed or reordered; [Kr91] and [CB89M] could not be read.

Research link: The new sections state the tree-module Hom basis (Crawley-Boevey 1989, Krause 1991), the almost-split sequences of string algebras (Butler–Ringel 1987), extension bases for gentle algebras (Çanakçı–Pauksztello–Schroll) and brick finiteness of special biserial algebras (Schroll–Treffinger–Valdivieso); rests on the README's references and the three texts read.

Scope: mainstream mathematics — Butler–Ringel, Comm. Algebra 15 (1987); Krause, J. Algebra 137 (1991) and Crawley-Boevey, J. Algebra 126 (1989), by their Elsevier DOIs; Çanakçı–Pauksztello–Schroll, Canad. J. Math. 73 (2021) and Schroll–Treffinger–Valdivieso, Math. Z. 299 (2021), by their Crossref records.

## Filed text

Filed text: none found.

## Not verifiable

- [Kr91] pp.187–193 (cited in §§4.3–4.4): paywalled, and the repository copy is on a host with no licence class; not read.
- [CB89M] pp.259–263 (cited in §4.4): paywalled; not read.

Automatic checks set aside as false positives: the scan for anchor tags flagged the line before the Layer 4 heading; it is the kept anchor of the renamed heading, placed where the rule on renamed headings puts it, and is not process residue.

## Source issues

- none

## For the human reviewers

- Licence: [Kr91] links a Paderborn University Library record and PDF (README references); the host could not be classified and the text was not read.
- Licence: [BR87] was read, in an earlier review, from the German National Library scan linked in the README references.
- Scope: several statements of §§4.4–4.12 are given as the roadmap's own deductions, not located in a source: the nilpotence bound, the syzygy iteration rules, the commutative-ring form, the inflation sequence, and the arbitrary-field forms, including the brick criterion of §4.12.
