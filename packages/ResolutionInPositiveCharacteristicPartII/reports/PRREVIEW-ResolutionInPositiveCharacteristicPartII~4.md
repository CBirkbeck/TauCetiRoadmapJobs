# Review of ResolutionInPositiveCharacteristicPartII (pull request #9181 at 2a39658)
**Verdict:** accepted

**Summary.** No blocking finding remains in this incremental re-review of the unchanged roadmap folder. The description needs two small corrections; there are no format notes. The deferred numbering item stands, and the previously recorded licence question remains for human reviewers.

## C01 — The description omits additions to LocalFieldsRamificationPartII’s supporting lists

The supplier paragraph ends “Nothing else in those folders changes”, but `TauCetiRoadmap/LocalFieldsRamificationPartII/README.md` also gains entries in its Layer 5 Dependencies (line 1508), consumers (line 1653), supplier contracts (lines 1842 and 1946), and references (line 2070). Before that final sentence, add: “LocalFieldsRamificationPartII also adds dependency, consumer, supplier and reference entries supporting §5.7.”

## C02 — The validation paragraph’s zero-path count is stale

The validation paragraph reports “0 path(s)” while two files are identified as changes beyond the permitted supplier additions: the README and Suggested.lean of SaturationAndQuantifierElimination. The README changes existing entries, including the names at line 207. Changes outside the declared roadmap folders would exceed this review’s scope, but both files belong to a folder explicitly included in this pull request and reviewed separately. Replace the claim with: “There are no changes outside the five declared roadmap folders and fingerprint record; the two reported files belong to the separately reviewed SaturationAndQuantifierElimination folder.”

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: README §§1.4, 3.2, 3.3, 4.2, 6.2 and 8.3 still cite Part III’s supplier sections by title; those sections remain at its head. The duplicate field-theorem declarations remain absent.
- C01 — not repaired: deferred (D01).
- C02 — repaired: §4.2, line 337, still explicitly restricts the source declaration to A finitely generated over k with fraction field K; the broader target retains its separate route.

## Verified sound

Incremental re-review of 0 changed lines since dbf164f. The title, description and opening `roadmap-summary` block were compared with the head and the change against the merge base. No section, target or source was added in this folder since that review.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.2(b), weights of multigradings, named in the description | A = k[t], K = k(t), degree grading; f = t² and t²+t³ | W = 2, 3; lead = t², t³. Membership in some P_d: true, false; lead(f)=f: true, false. | both directions agree on homogeneous and mixed-degree inputs | description checked; statement unchanged |

Rows for untouched statements stand as in the previous review, of dbf164f.

- Seeded sample: 0 sampled passages changed; the previous locator checks stand. No additional source locator or pinned library declaration required verification for this diff.
- Supplier interfaces: the five uses in §§1.2, 2.2, 3.3, 4.5 and 8.2 still have their stated inputs in SaturationAndQuantifierElimination §3.5, LocalFieldsRamificationPartII §5.7 and DerivedDeRhamCohomology §0.27; the intervening supplier edits preserve them.
- Previous repair: Part III §§3.2, 3.6 and 5.4, its three shared supplier additions, and Part V §7.4 were reopened at the listed heads; the ownership split and the named-input qualifications persist.
- Lean: targeted build and direct elaboration pass with only three `sorry` warnings. The three elaborated headline signatures retain their hypotheses; the unchanged file’s earlier binder and padding checks stand.
- Automatic checks: dependency, section and supplier-gap checks pass; all other gate checks pass except the two scope flags set aside below. The independent outside-scope diff is empty; both reviewed files are regular files and `core = true` is present.
- PR text: the new-folder status, three headlines, conditional SR_k and RC_k inputs, five supplier sections, four appended supplier theorems, ownership split and merge order match the head; C01–C02 address the remaining description discrepancies.
- Filed text: 0 sections compared anew (no changed passages); prior comparisons for board issue 40703 stand; departures: none introduced. Beyond the filed text: no new target in this diff. No fingerprint transition belongs to this folder.

Dependency and section output:

```text
depcheck: 157 roadmaps, 912 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristicPartIII (#9170 at 3420867); ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a); ResolutionInPositiveCharacteristic (#7690 at 02752b8)
sections: 0 finding(s) against 2f47a83816fd (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: the previous scope audit of ResolutionInPositiveCharacteristicPartIII, ResolutionInPositiveCharacteristicPartV, ResolutionInPositiveCharacteristicPartVII, ResolutionInPositiveCharacteristicPartIV, ResolutionInPositiveCharacteristicPartVI and LocalUniformization stands. Part III’s and Part V’s cited interfaces were reopened: formal motions, orbits and refinement remain Part III’s; weights, frames and valuation families remain Part V’s. The shared graded-ring, field-p-basis and valuation-p-basis results remain in Part III’s supplier additions. No new ownership conflict arises; D01 retains the numbering collisions.

Source independence: changed passages only; 0 changed roadmap passages and 0 sources newly compared. The previous comparison stands: OAI26lib has the largest share, 48 of 48 locators. No layer was added, removed or reordered, so the arrangement comparison stands; no new source material is reused.

Research link: the graded ring of a valuation and its transcendence-degree formula, used in 1.4 and 8.3, are tools of Teissier's valuative programme for local uniformization (Teissier 2003, §2.3 and Proposition 3.5; README References). GAR_k is the affine core of log resolution in positive characteristic (README Summary).

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”) meets the published, personal and importance tests: openai/math, lean/OAI at 25d68c0 (unrefereed, read at the repository), carries `affine_resolution`, `exists_finite_frame_cover`, `Weight.exists_of_multigrading` and the central notions. Field: algebraic geometry. No cited author matches CBirkbeck.

## Not verifiable

- none

Automatic checks set aside as false positives: the reports that `TauCetiRoadmap/SaturationAndQuantifierElimination/README.md` and `TauCetiRoadmap/SaturationAndQuantifierElimination/Suggested.lean` exceed the permitted changes; changes must stay within the declared roadmap folders and fingerprint record, and this folder is explicitly included and reviewed separately.

## Source issues

- none

## For the human reviewers

- Licence: `Weight`, `MarkedAlgebra`, `ValuationFamily` and `ExtensionData` in `Suggested.lean` follow, field for field with new names, structures in openai/math (lean/OAI/AlgebraicGeometry/Resolution, commit 25d68c0, Apache-2.0). Whether a notice is needed remains for a human to decide.
