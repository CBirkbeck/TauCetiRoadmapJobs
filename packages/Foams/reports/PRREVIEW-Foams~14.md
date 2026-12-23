# Review of Foams (pull request #7229 at 5df2edb)
**Verdict:** accepted

**Summary.** Accepted: the one small correction of the previous review is repaired, and the repair is right: every former K2/K3 label is now a citation of KhovanovHomology §§2.5–2.8 or §3.7, and each cited section states what Foams takes from it. The title and description agree with this folder's change. No finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

The previous report had no R findings. Its one small correction:

- C01 — repaired: §7.4 now cites “KhovanovHomology §2.5's” ports and equivalences, “§2.7's degree”, “§3.7's” closed evaluation; its Needs line, the Layer 7 Dependencies, the ownership paragraph and the Lean docstring cite §§2.5–2.8 and §3.7. No K2/K3 label remains.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §7.4, degree preserved: Foams χ(Σ)−r against KhovanovHomology §2.7 | r=2: identity of a matching (two strips), saddle between the two matchings (a disc); r=0: birth, sphere, torus | Foams: 2−2=0, 1−2=−1, 1, 2, 0; §2.7 and its Check: 0, −1, 1, 2, 0 | Agrees | Citation only |
| §7.4, closed evaluation against KhovanovHomology §3.7 | Sphere, torus over ℤ and ℤ/2 | Foams Examples: 0 and 2 (both 0 mod 2); §3.7 Check: ε(1)=0, ε(mΔ(1))=ε(2X)=2 | Agrees | Citation only |
| §7.4, invariance under the supplier's equivalence (§2.5) | The five generators Foams lists | §2.5 generates by marking-preserving isomorphisms, stellar and edge subdivisions, inverses, diagonal flip, relative versions with collars: all five present | Covered | Citation only |
| Ownership paragraph: category modulo S, T, 4Tu from §§2.5–2.8 | The three relations | §2.7 quotients by sphere = 0, torus = 2·(removed), four-tube; §2.8 shifts and `Mat_` envelope, which §7.4's extension to finite sums uses | Covered | Citation only |

Untouched statements and their adversarial rows stand as in the previous review, of `d83eb19`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 7.4 | KhovanovHomology §2.5 | yes, `TauCetiRoadmap/KhovanovHomology/README.md` line 476 | yes | Based cyclically ordered port set B; presentation equivalence |
| 7.4 | KhovanovHomology §2.7 | yes, line 523 | yes | Degree χ − r for \|B\| = 2r; relations S, T, 4Tu |
| 7.4 | KhovanovHomology §§2.5–2.8 | yes, lines 476–559 | yes | Formal surface category, shifts, additive envelope |
| 7.4 | KhovanovHomology §3.7 | yes, line 776 | yes | Closed evaluation, component/genus formula, normal-form gluing; the linked anchor is kept at line 577 |
| Layer 7 Dependencies | KhovanovHomology §§2.5–2.8 and 3.7 | yes | yes | Same sections |
| 7.4 | LinkDiagrams §1.8 | yes | yes | Unchanged since the previous review |

- Source locators newly checked: 0; the diff changes no locator and no sourced statement, and no seeded target lies in the changed passages.
- Supplier citations: 6 rows resolved at this head; the signs check reports `signs: 0 problem(s)`.
- Dependency output: `depcheck: 85 roadmaps, 342 edges, 0 problem(s)`. Section output: `sections: 0 finding(s) against 992c940595bd (CYCLE, UNRESOLVED and HELD block)`.
- The worker's automatic checks all passed at this head. A hand run of the gate reports only the pull request's other own roadmap folders as changes outside the folder; the diff outside those folders and the fingerprint record is empty.
- Elaboration of `TauCetiRoadmap/Foams/Suggested.lean`: three `sorry` warnings, nothing else. The diff changes one docstring line and no declaration; the 11 signatures are unchanged, so no binder comparison or one-tactic probe was repeated.
- Fingerprints: 66 Foams transitions, all recorded and read as editorial, no problem with the record; the text changed since `d83eb19` replaces labels by section citations and requires nothing more of any unit. Record comparison: 8 layers kept, no heading or declaration removed.
- Pull request text: the description's sentence on Foams (former labels K2 and K3 become KhovanovHomology §§2.5–2.8 and §3.7, in the README and the docstring; planar citations repointed to LinkDiagrams) agrees with the 47-line base-to-head change; the title names the pull request's main change; no Foams change is left unstated.
- Filed text: none found.

Overlap check: read GlNLinkHomologyFunctoriality, AnnularKhovanovHomology, KhovanovArcAlgebras, EquivariantKhovanovHomology and KnottedSurfaceMovies (open), EquivariantGlNLinkHomology, TwoKacMoodyAlgebras and KnottedSurfaceMovies (main), as the previous review did; the third list is empty. The change moves no object: the formal surface category and closed evaluation remain KhovanovHomology's, the comparison KH4 Foams's. No other open pull request changes Foams.

Source independence: changed passages only; 9 changed README passages and 1 docstring line compared with KhovanovHomology §§2.5–2.8 and 3.7, none shared beyond section citations; no external source wording added. Largest locator share remains gmw, as recorded previously; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: foam evaluation, state spaces and foam 2-categories are the algebraic input of colored gl(N) link homology and its functoriality (Robert–Wagner 2020; Ehrig–Tubbenhauer–Wedrich 2018) and of the monoidal 2-categories of Goertz–Marino–Wedrich (preprint, 2026). This rests on the README's summary and scope and on the venues read below.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Robert–Wagner, Quantum Topol. 11 (2020) 411–487 (publisher's page); Ehrig–Tubbenhauer–Wedrich, Proc. LMS 117 (2018) 996–1040, and Bar-Natan, Geom. Topol. 9 (2005) 1443–1499 (arXiv journal references). The Goertz–Marino–Wedrich preprint counts together with these.

## Filed text

Filed text: none found.

## Not verifiable

- External source locators were not reopened: the change alters supplier citations only, and their earlier verification status is unchanged.

## Source issues

- none

## For the human reviewers

- none
