# Review of Foams (pull request #7229 at d83eb19)
**Verdict:** accepted

**Summary.** Accepted: the changed supplier citations resolve and introduce no mathematical defect. Three previous corrections are repaired; one small correction remains, with no format notes or blocking findings. The title and description agree with this folder's change, and nothing further is referred to human reviewers.

## C01 — The former K2 and K3 labels still obscure the formal-surface supplier citations

Readers must translate labels absent from the supplier's headings. In `TauCetiRoadmap/Foams/README.md`, §7.4 still says “KhovanovHomology K2's” (line 2583) and “K3’s closed evaluation” (lines 2644–2645); the Layer 7 Dependencies, ownership paragraph and `TauCetiRoadmap/Foams/Suggested.lean` line 27 retain them too. `TauCetiRoadmap/KhovanovHomology/README.md` supplies the intended material in §§2.5–2.8 (lines 476–559) and §3.7 (line 776), and keeps the old link anchors. Replace the former labels with these section citations. This carries forward previous C04; no mathematical statement changes.

## Previous findings

The previous report had no R findings. Its four small corrections are accounted for here:

- C01 — repaired: §7.2, line 2468, now explicitly names LinkDiagrams §§2.1, 2.2 and 2.5.
- C02 — repaired: §7.4's Needs line names LinkDiagrams §1.8; the supplier table explicitly includes KH4's crossingless models.
- C03 — repaired: §§0.9 and 2.4 name LinkDiagrams §§1.6 and 1.8; §7.2 names §§1.6, 1.8, 2.1, 2.2 and 2.5.
- C04 — not repaired: K2/K3 remain in §7.4, Layer 7 Dependencies, ownership and the Lean docstring; carried as C01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §§0.9, 2.4 and KH4: LinkDiagrams §1.8 closure | Four ports; matchings {12,34}, {23,41} | Equal matchings: 2 glued cycles = 2 circles; different matchings: 1 four-cycle = 1 circle | Agrees | Citation repair only |
| §2.4 planarity criterion, seeded target | Theta graph; τ=(aA)(bB)(cC); rotations (abc)(ACB) and (abc)(ABC) | First: F=3, 2−3+3=2; second: F=1, 2−3+1=0 | Prescribed planar rotation passes; other fails | Needs narrowed |
| §7.2: cited relative extension | Constant family of embedded circles | Velocity 0; ambient flow id; restriction id; fixed-germ displacement 0 | Supplier covers stationary case | Citation clarified |
| KH4 closed evaluation, C01 | ℤ[X]/(X²); sphere, torus; reduction modulo 2 | ε(1)=0; ε(mΔ(1))=ε(2X)=2; modulo 2 both 0, as Foams states | Agrees | Replace supplier labels only |

Untouched statements and their adversarial rows stand as in the previous review of `16a3d48`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.9 | LinkDiagrams §§1.6 and 1.8 | yes, lines 269, 320 | yes | Open disc models, gluing and local calculus |
| 0.9 | TemperleyLieb Layer 2 | yes, §2.5, line 390 | yes | General monoidal presentations |
| 2.4 | LinkDiagrams §§1.6 and 1.8 | yes, lines 269, 320 | yes | Disc/band models and planar gluing; web adapter stays in Foams |
| 7.2 | LinkDiagrams §§1.6 and 1.8 | yes, lines 269, 320 | yes | Ports, collars and local planar calculus |
| 7.2 | LinkDiagrams §2.1 | yes, line 404 | yes | Realizations and controlled relative smoothing |
| 7.2 | LinkDiagrams §2.2 | yes, line 438 | yes | Complement and boundary-orientation dictionaries |
| 7.2 | LinkDiagrams §2.5 | yes, line 521 | yes | Relative extension with fixed germs and smooth parameters |
| 7.2 | GeometricTopology §2.2 | yes, line 1139 | yes | Bicollared Schoenflies with boundary parametrization |
| 7.2 | GeometricTopology §3.3 | yes, line 1388 | yes | Relative isotopy extension; Foams retains collar and regularity hypotheses |
| 7.4 | LinkDiagrams §1.8 | yes, line 320 | yes | Crossingless matchings with isolated circles |
| 7.4 | KhovanovHomology Layer 2 and K3 | yes, §§2.5–2.8 and §3.7 | yes | Formal surface category and closed evaluation; C01 |
| supplier table | LinkDiagrams §§1.6 and 1.8 | yes | yes | KH4 now explicitly included |

- Source locators newly checked: 0; no locator or sourced statement changed. The seeded §2.4 was checked where its Needs line changed; other seeded targets are untouched.
- Supplier citations: 12 table rows resolved against the named roadmaps; supplier line numbers refer to their README files. No new library declaration is cited by the six changed passages.
- Dependency output: `depcheck: 66 roadmaps, 238 edges, 0 problem(s)`; section output: `sections: 0 finding(s) against 992c940595bd (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks supplied for this head all passed. Independent gate rerun passed the substantive checks, including supplier gaps, and flagged only the separately authorized folders; the explicit outside-folder diff is empty.
- Targeted build succeeded; direct `lake env lean` elaboration succeeded with only three sorry warnings. The build also emitted a Mathlib module-system advisory. All 11 supplied elaborated signatures and the Lean file are unchanged; no binder repair or new one-tactic probe was needed.
- Record and fingerprints: all 8 layers and every declaration retained; comparison with main supports the editorial classification of all 66 Foams fingerprint transitions, including the four units with changed own text.
- Pull request text: the title's LinkDiagrams extraction and the prose's repointed Foams citations agree with the 29-line base-to-head diff; the formal-surface category and closed evaluation remain KhovanovHomology's. No Foams change requiring disclosure is omitted.
- Filed text: none found.

Overlap check: read GlNLinkHomologyFunctoriality, AnnularKhovanovHomology, KhovanovArcAlgebras, EquivariantKhovanovHomology and KnottedSurfaceMovies (#7143), plus main EquivariantGlNLinkHomology, TwoKacMoodyAlgebras and KnottedSurfaceMovies. Shared foam evaluation, state spaces, enrichment and disk categories remain Foams-owned inputs to these roadmaps; the changed planar-calculus references point to LinkDiagrams, and formal surfaces to KhovanovHomology. The third closest-roadmap list is empty; no other open pull request changes Foams.

Source independence: changed passages only; all 6 changed passages compared with their supplier text, with no source exposition or reused material added. No external source passage required comparison. Largest locator share remains gmw, 22 reference links, as recorded previously; no layer was added, removed or reordered, so arrangement was not rechecked.

Research link: foam evaluation, state spaces and foam 2-categories are the algebraic input of colored gl(N) link homology and its functoriality (Robert–Wagner 2020; Ehrig–Tubbenhauer–Wedrich 2018) and of the monoidal 2-categories of Goertz–Marino–Wedrich (preprint, 2026). This rests on the README's summary and scope and on the venues read below.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Robert–Wagner, Quantum Topol. 11 (2020) 411–487 (publisher's page); Ehrig–Tubbenhauer–Wedrich, Proc. LMS 117 (2018) 996–1040, and Bar-Natan, Geom. Topol. 9 (2005) 1443–1499 (arXiv journal references). The Goertz–Marino–Wedrich preprint counts together with these.

## Not verifiable

- External source locators were not reopened: the incremental change alters supplier citations only; their prior verification status is unchanged.

Automatic checks set aside as false positives: the rule against changes beyond the pull request's authorized scope prevents unrelated edits, but the standalone rerun incorrectly flags nine expressly authorized roadmap folders; excluding those folders and the authorized fingerprint record leaves no changes outside Foams.

## Source issues

- none

## For the human reviewers

- none
