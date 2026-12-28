# Review of Forcing (pull request #7280 at 89e4dea)
**Verdict:** accepted

**Summary.** Accepted: no finding remains. The four changed lines add §7.2, where the ground-internal chain condition is defined, to the `*Needs:*` lines of 8.1 and 8.9, which repairs the first small correction of the previous review without creating a cycle; the description now says that the only file changed outside the roadmap folders is the fingerprint-change record, which repairs the second. There are no small corrections and no format notes, and nothing new is left for a human to decide.

## Deferred findings

- D01 — stands

## Previous findings

- C01 — repaired: line 670 reads "*Needs:* §§1.1, 4.1–4.2, 7.1–7.2; Mathlib finite sets and cardinals." and line 748 "*Needs:* §§4.1–4.2, 7.2, 8.7–8.8; Mathlib well-founded recursion and countable additivity."
- C02 — repaired: the description now reads "Outside the roadmap folders, this pull request adds only `goals/fingerprint-changes/AutomorphismsOfTheAffinePlane-74a8f7ef.toml`"; the sentence on the two goals lists is gone.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §§8.1, 8.9 internal ccc against their *Needs:* lines (the changed lines) | Countable transitive ground `M`; `Fn(ω, ω₁^M)` and `Fn(I, 2)` in `M` | External ccc (7.1): both hold, every poset of `M` is countable outside. Internal ccc (7.2): `{(0, α)}` is an antichain of size `ω₁^M` in the first, so it fails and `ω₁^M` collapses; holds for the second by the Δ-system in `M` | The two notions differ on an instance, so 8.1 and 8.9 need 7.2; both lines now list it | none |
| *Needs:* graph after the two additions | Paths from 7.2 back to 8.1 or 8.9 | 7.2 needs §§0.3, 4.5–4.6, 5.6, 7.1; 7.1 needs §§0.3–0.5, 2.5; 5.6 needs §§5.1–5.5; none of these is in Layer 8 | No cycle; the section check agrees (0 findings) | none |
| §8.3 and §8.10 (they cite 8.1 and 8.9 and already listed 7.2) | Whether their lists stay consistent | 8.3: §§1.3–1.5, 4.3, 4.6, 5.6, 7.2, 8.1–8.2; 8.10: §§4.3, 4.6, 5.6, 7.2, 8.9 | 7.2 now precedes both along either edge | none |

The rows for untouched statements stand as in the previous review, of `6911ccf`.

- Changed passages read: the two `*Needs:*` lines (README lines 670 and 748) against the text of 8.1, 8.9, 7.1 and 7.2 and against the Layer 8 Dependencies paragraph ("Layers 1 and 7 for the finite-condition examples; for random forcing, Layers 2–7"), which already covers Layer 7 for both. Neither changed section cites another roadmap, so no supplier-citation table is owed.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 167 roadmaps, 1146 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 4d6c8b43c618 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/Forcing/Suggested.lean`: 20 `sorry` warnings and nothing else; the file is unchanged since `6911ccf`.
- Record and fingerprints: 8.1 and 8.9 are new units with no fingerprint on the base, so the two lines change the fingerprint of `Forcing.Layer8` alone, recorded and read as `editorial`; a listed prerequisite adds nothing to prove, so the kind is right. 0 unclassified, 0 problems with the record file. All ten layers and 62 sections remain.
- Pull request text: the `Forcing` paragraph checked against the head: 62 headings 0.1–9.5, 62 `*Needs:*` paragraphs, 9 "### Checks" headings (Layers 0–7 and 9), `*In Tau Ceti:*` lines in 3.3 and 4.1 only; the sentence on files outside the roadmap folders agrees with the diff against the base (one file under `goals/`). No sentence contradicts the head.
- Overlaps: no cited id dropped by an open pull request, none defined only by an open revision; the other open pull request touching this roadmap merges cleanly. Metadata: `topic = "math.LO"`, `core = true`. No file outside the pull request's own folders and record changed.
- Seeded sample: of the 15 sampled sections none is 8.1 or 8.9; none changed since `6911ccf`, and no source text was needed.
- Filed text: none found.

Overlap check: read TransitiveModelsAndAbsoluteness, MeasurableCardinalsAndUltrapowers, InfinitaryLogic as recorded; the change adds no object, so ownership is as before: Forcing owns the set language, the ZFC sentences and the Δ₀ fragment, TransitiveModelsAndAbsoluteness the class theory; nothing else shared.

Source independence: changed passages only; 2 `*Needs:*` lines compared, section numbers alone, none shared with a source. Largest locator share remains Karagila, 21 of about 43, as recorded previously; no layer was added, removed or reordered, so the arrangement comparison stands.

Research link: the forcing theorem, ZFC preservation and the Cohen model of ¬CH are the base of independence proofs (Kunen 2011; Jech 2003); Layers 3 and 6 are the setting of Hamkins–Seabold (2012) and of the Han–van Doorn (2019) formalisation; rests on the README's references.

Scope: mainstream mathematics — the change adds no target or source (its 62 headings title existing items). Its headline targets are textbook theorems in Jech, *Set Theory* (Springer Monographs in Mathematics, 2003; Crossref), formalised by Han–van Doorn (LIPIcs 141, ITP 2019; DataCite).

## Filed text

Filed text: none found.

## Not verifiable

- The description is quoted up to a cut inside its generated merge-order block; its prose lies before the cut and was read in full, the generated blocks after it were not.

## Source issues

- none

## For the human reviewers

- none
