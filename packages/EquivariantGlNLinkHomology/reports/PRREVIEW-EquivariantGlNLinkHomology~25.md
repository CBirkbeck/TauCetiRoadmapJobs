# Review of EquivariantGlNLinkHomology (pull request #7229 at d83eb19)
**Verdict:** accepted

**Summary.** Accepted: the changed supplier citations resolve and preserve the mathematical statements. One small correction remains in the supplier’s consumer list; there are no blocking findings or format notes. The title and description accurately describe this folder’s changes, and no additional question needs a human decision.

## C01 — LinkDiagrams’ consumer entry still omits the generic presentations used here

The consumer entry in `TauCetiRoadmap/LinkDiagrams/README.md`, lines 840–842, lists this roadmap’s uses of §§1.6, 1.8, 1.9, 2.9 and 3.3, but omits §2.6. `TauCetiRoadmap/EquivariantGlNLinkHomology/README.md`, lines 462–466 and 1085–1086, now explicitly consumes its generic presentations and comparison move words. Add “the generic presentations and comparison move words (§2.6)” to that consumer entry. The actual dependency is correctly recorded here, so this is not blocking.

## Previous findings

- C01 — partly repaired: Conventions 7, §3.2, Layer 3 Dependencies and the supplier contract now cite LinkDiagrams §2.6; KhovanovHomology §4.6 is explicitly the comparison pattern. Only LinkDiagrams’ consumer entry remains incomplete.

The previous report had no P1 or P2 findings.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §3.2 invariance, using §3.1 | Positive 1-labelled curl, N = 2 | Degree 0: q² + 1; degree 1: q². Cancelling the equal pair leaves 1, the straight strand. | Agrees with invariance | Supplier citation only |
| Conventions 7, chart used by §3.2 | y = (1,0,0); y = 0 | Inverse images: ((1,0,0),0), (0,−1); chart returns (1,0,0), 0; denominators 1, 2. | Both inverse checks hold | Supplier citation only |

Rows for untouched statements stand as in the previous review of `16a3d48`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.2; Layer 3 Dependencies | KhovanovHomology §4.6 | yes, line 1088 | yes | Smooth-link complexes and comparison equivalences; now explicitly a pattern |
| 3.2; Layer 3 Dependencies | LinkDiagrams §1.9 | yes, line 342 | yes | Planar move relation and native equivalence |
| Conventions 7; 3.2; Layer 3 Dependencies; supplier contract | LinkDiagrams §2.6 | yes, line 565 | yes | Finite labels, generic representatives, supported comparison words |
| 3.2; Layer 3 Dependencies | LinkDiagrams §2.9 | yes, line 627 | yes | Dictionary retains actual move supports and placement data |
| Conventions 7; 3.2; Layer 3 Dependencies | LinkDiagrams §3.3 | yes, line 765 | yes | Affine chart and orientation transport |
| Layer 3 Dependencies | Foams §§2.6–2.8 | yes, lines 1035, 1086, 1200 | yes | Local relations, planar reduction, integral freeness; unchanged inputs |

- Source locators newly requiring verification: 0; none of the seeded targets changes. The five changed passages only correct supplier attribution.
- Pinned declarations opened: Tau Ceti `KnotTheory/PDCode/Oriented/Reidemeister/Equivalence.lean:130`; Mathlib `Algebra/Homology/Homotopy.lean:692`.
- Elaboration passed with only `sorry` warnings at lines 48 and 80; all eight declarations are unchanged, so signature and padding probes were not repeated.
- Automatic checks at this head all passed, including the targeted build and supplier-gap check; independent reruns: `depcheck: 66 roadmaps, 239 edges, 0 problem(s)`; `sections: 0 finding(s) against 992c940595bd (CYCLE, UNRESOLVED and HELD block)`.
- Record and fingerprints: the base-to-head changes preserve all seven layers and all declarations; direct comparison supports editorial classification of the citation changes, including inherited fingerprint transitions.
- PR text: “The citations of the moved units are repointed to LinkDiagrams in … EquivariantGlNLinkHomology” matches the 51-line base-to-head README diff and added supplier contract; no declaration or layer was removed. The outside-folder exclusion check returned no changes.
- Filed text: none found.

Overlap check: the previous closest-roadmap audit stands for unchanged objects; read LinkDiagrams and KhovanovHomology at this head, and Foams and KnottedSurfaceMovies on main. Generic labelled presentations belong to LinkDiagrams §2.6; KhovanovHomology §4.6 applies them to Khovanov complexes. No new object is planned twice.

Source independence: changed passages only — five passages inspected, all changes concern roadmap citations, with no new source expression or reused material. No external source comparison was needed. Largest locator share remains the previous review’s ETW17 estimate, about 23 of about 95; no layer was added, removed or reordered, so arrangement was not compared again.

Research link: Layers 5–7 state Rose–Wedrich's split deformation theorem (2016), the generalized Lee theorem of Gornik (2004), Lobb (2009) and Wu, and the filtration invariants of Lewark–Lobb (2016), which Lobb's slice-genus bound and the sl(N) concordance invariants rest on; from the README's summary and references.

Scope: mainstream mathematics — Rose–Wedrich, Geom. Topol. 20 (2016); Ehrig–Tubbenhauer–Wedrich, Proc. LMS 117 (2018); Lobb, Adv. Math. 222 (2009); Lewark–Lobb, Proc. LMS 112 (2016). Venues verified from arXiv journal references with DOIs. The change adds no section, target or source.

## Not verifiable

- None within the incremental review’s changed passages; untouched source limitations remain as recorded in the review of `16a3d48`.

## Source issues

- none

## For the human reviewers

- none
