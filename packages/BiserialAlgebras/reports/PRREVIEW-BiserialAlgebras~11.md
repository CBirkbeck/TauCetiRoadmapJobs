# Review of BiserialAlgebras (pull request #9357 at 84970ba)
Folder: `TauCetiRoadmap/RepresentationTheory/BiserialAlgebras/`
**Verdict:** accepted

**Summary.** Accepted: the previous fingerprint correction is repaired, and the revised title and description agree with this head. The roadmap files are unchanged since `a0a809e`; no findings, small corrections or format notes remain in this incremental review. The three previously recorded matters for human reviewers remain.

## Previous findings

- R01 — repaired: the already-repaired §4.3 citation remains “QuiverRepresentations §§1.1 and 3.2”; neither it nor the other previously repaired passages changed.
- C01 — repaired: `goals/fingerprint-changes/biserial-tree-meshes.toml` classifies Layer 4 as strengthened and the other 71 transitions as editorial; all entries are recognized, and the description accurately reports them.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §4.4 coefficient comparison, cited by the description's Lean-prototype sentence | R = ℤ/4; classes {0,1}, {2}; excluded set ∅, {0}, or {0,2} | Compatible vectors and coordinate functions number 16/16, 4/4, 1/1 respectively; for {0}, (0,0,r) maps to r, with r=0,1,2,3. | Bijections; forced zeros propagate across their class | none |

The rows for untouched statements stand as in the previous review, of `a0a809e`.

- Incremental scope: 0 changed roadmap lines; both files are byte-identical to the previous head; no new source locator or supplier citation to sample.
- Fingerprints: 72 transitions recognized, 71 editorial and 1 strengthened, 0 unclassified; the base-to-head diff preserves existing statements and adds §§4.3–4.12.
- Description: checked all prose against §§4.3–4.12, worked examples at README lines 521–533, the three added Lean declarations and the record; no omitted removal or supplier change.
- Elaboration: direct `lake env lean` on `Suggested.lean` passed with ten `sorry` warnings and no errors; no signature changed.
- Automatic checks: dependency output `depcheck: 180 roadmaps, 1074 edges, 0 problem(s)`; section output `sections: 0 finding(s) against 83b55e7459fb (CYCLE, UNRESOLVED and HELD block)`; supplier-gap check passed. Full gate has only the anchor false positive identified below; targeted build rerun passed (18424 jobs), with only the ten expected `sorry` warnings.
- Outside-folder check: no other change beyond the authorized fingerprint record; the family index is unchanged and retains `core = true`.
- Filed text: none found.

Overlap check: carried forward from `a0a809e`: QuiverRepresentations, ArtinAlgebras and SpeciesAndHereditaryArtinianRings; no new object or ownership change. The current overlap results report no conflicting revision or dropped cited id.

Source independence: changed passages only; 0 roadmap passages changed, so 0 new comparisons with sources; no layer added, removed or reordered since `a0a809e`. The prior source and arrangement review stands; [Kr91] and [CB89M] remain unread.

Research link: The new sections state the tree-module Hom basis (Crawley-Boevey 1989, Krause 1991), the almost-split sequences of string algebras (Butler–Ringel 1987), extension bases for gentle algebras (Çanakçı–Pauksztello–Schroll) and brick finiteness of special biserial algebras (Schroll–Treffinger–Valdivieso); rests on the README's references and the three texts read.

Scope: mainstream mathematics — Butler–Ringel, Comm. Algebra 15 (1987); Krause, J. Algebra 137 (1991) and Crawley-Boevey, J. Algebra 126 (1989), by their Elsevier DOIs; Çanakçı–Pauksztello–Schroll, Canad. J. Math. 73 (2021) and Schroll–Treffinger–Valdivieso, Math. Z. 299 (2021), by their Crossref records.

## Filed text

Filed text: none found.

## Not verifiable

- [Kr91] pp.187–193 (cited in §§4.3–4.4): the previous review could not read a legally classified copy; unchanged and not reopened.
- [CB89M] pp.259–263 (cited in §4.4): paywalled; unchanged and not reopened.

Automatic checks set aside as false positives: the process-residue scan flags README line 144; this is the preserved anchor of the renamed Layer 4 heading, immediately before that heading, not process residue.

## Source issues

- none

## For the human reviewers

- Licence: [Kr91] links a Paderborn University Library record and PDF (README references); the host could not be classified and the text was not read.
- Licence: [BR87] was read, in an earlier review, from the German National Library scan linked in the README references.
- Scope: several statements of §§4.4–4.12 are given as the roadmap's own deductions, not located in a source: the nilpotence bound, the syzygy iteration rules, the commutative-ring form, the inflation sequence, and the arbitrary-field forms, including the brick criterion of §4.12.
