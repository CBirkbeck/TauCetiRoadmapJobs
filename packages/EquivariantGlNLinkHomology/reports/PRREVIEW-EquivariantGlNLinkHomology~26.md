# Review of EquivariantGlNLinkHomology (pull request #7229 at 5df2edb)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the review of `d83eb19`, and the one open point of that review, the incomplete consumer entry in LinkDiagrams, is repaired at this head. The title and description, read against this folder's change and against the head, state nothing the head contradicts and leave out no change of this folder. No findings, no small corrections, no format notes; nothing is left for a human to decide.

## Deferred findings

- D01 — resolved: the EquivariantGlNLinkHomology consumer entry of `TauCetiRoadmap/LinkDiagrams/README.md` (lines 840–842) now names the generic presentations and comparison move words of §2.6.

## Previous findings

- C01 — repaired: the LinkDiagrams consumer entry reads "the generic presentations and comparison move words of §2.6, the planar move relation and its dictionary (§§1.9, 2.9) and the affine chart (§3.3)".

The previous report had no P1 or P2 findings.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions 7, linking number as half the signed count of crossings between components (compared through LinkDiagrams §§2.6, 3.3) | Positive Hopf link; its mirror; two-component unlink with one overlap | Signed counts 2, −2, (+1) + (−1) = 0; halves 1, −1, 0; a second move adds a ±1 pair, total unchanged | Integer, sign-sensitive, move-invariant | none |

Rows for untouched statements stand as in the previous review, of `d83eb19`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1; Layer 2 Dependencies | LinkDiagrams §§1.6, 1.8 | yes, lines 269, 320 | yes | Disc/band and open models, local planar calculus |
| 3.2; Layer 3 Dependencies | LinkDiagrams §§1.9, 2.9 | yes, lines 342, 627 | yes | Planar move relation and dictionary |
| Conventions 7; 3.2; Layer 3 Dependencies | LinkDiagrams §2.6 | yes, line 565 | yes | Generic representatives and supported comparison words for finite labelled smooth links |
| Conventions 7; 3.2; Layer 3 Dependencies | LinkDiagrams §3.3 | yes, line 765 | yes | Affine chart |
| 3.2; Layer 3 Dependencies; supplier contract | KhovanovHomology §§3.6, 4.6 | yes, lines 741, 1088 | yes | Formal complexes with boundary; smooth-link invariance as the pattern |

- Folder diff since `d83eb19`: 0 lines; the base-to-head diff (51 lines, README only) was read again against the description: seven layers kept, no declaration removed, one heading added (`### From LinkDiagrams`).
- Changes outside the folder since `d83eb19`: the LinkDiagrams consumer entry (the repair of C01), Foams label replacements (no section this roadmap cites changes: Foams §§2.3, 2.6–2.8, 2.10, 4.1, 6.1–6.2, 7.1–7.3 untouched) and the fingerprint record's digest and note. Nothing outside the pull request's own folders and record.
- Pull request text: "The citations of the moved units are repointed to LinkDiagrams in … EquivariantGlNLinkHomology" and "EquivariantGlNLinkHomology, for §§3.6 and 4.6" agree with the head (the KhovanovHomology contract here is §§3.6, 4.6; KhovanovHomology's consumer list, line 1979, says the same). No sentence about this folder is contradicted; the added supplier is stated.
- Cross-roadmap citations resolved at this head: 8 section ids in LinkDiagrams and KhovanovHomology (table above).
- Elaboration of `Suggested.lean`: passes, `sorry` warnings at lines 48 and 80 only. Automatic checks at this head: all passed, including the targeted build and the supplier-gap check. Own reruns: `depcheck: 85 roadmaps, 343 edges, 0 problem(s)`; `sections: 0 finding(s) against 992c940595bd (CYCLE, UNRESOLVED and HELD block)`.
- Fingerprints: the record classifies every unit of this folder as editorial and the check reads it so; the base-to-head changes are citation retargets only (same hypotheses and conclusions), so editorial is right.
- Filed text: none found.

Overlap check: read LinkDiagrams, KhovanovHomology and Foams at this head; the closest-roadmap audit of the earlier full review stands for the unchanged text. Generic labelled presentations and the affine chart are owned by LinkDiagrams (§§2.6, 3.3), formal complexes and smooth-link invariance by KhovanovHomology (§§3.6, 4.6); nothing is owned twice.

Source independence: changed passages only — no passage of the folder changed since `d83eb19`, so none was compared; no layer was added, removed or reordered, so the arrangement was not compared again. Largest locator share remains ETW17, about 23 of about 95, as in the earlier full review.

Research link: Layers 5–7 state Rose–Wedrich's split deformation theorem (2016), the generalized Lee theorem of Gornik (2004), Lobb (2009) and Wu, and the filtration invariants of Lewark–Lobb (2016), which Lobb's slice-genus bound and the sl(N) concordance invariants rest on; from the README's summary and references.

Scope: mainstream mathematics — Rose–Wedrich, Geom. Topol. 20 (2016); Ehrig–Tubbenhauer–Wedrich, Proc. LMS 117 (2018); Lobb, Adv. Math. 222 (2009); Lewark–Lobb, Proc. LMS 112 (2016). Venues verified from arXiv journal references with DOIs. The change adds no section, target or source.

## Filed text

Filed text: none found.

## Not verifiable

- None within this incremental re-review; the source limitations recorded by the earlier full review stand for the untouched text.

## Source issues

- none

## For the human reviewers

- none
