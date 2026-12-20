# Review of GeometricTopology (pull request #3784 at 508203d)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `328cbd6`. The head is the one the previous review read, and that review had no findings; its two small corrections were checked again and both still stand. The change is one paragraph of 8.5.2: the *Needs:* list is word for word that of `main`, the remark about geometrization now stands outside it, and its pointer agrees with GeometricTopologyPartII §§8.4 and 9.1 at this head, which prove 5.4's cyclic surgery theorem from geometrization as 8.6 states it. The roadmap is accepted with two small corrections, neither blocking (the fingerprint record after DehnSurgeryIntersectionGraphs merges, and a wrong page in untouched text of 8.5.1); no format notes, and nothing is left for a human to decide.

## C01 — The fingerprint record for 8.5.2 will classify nothing once DehnSurgeryIntersectionGraphs has merged

Not repaired, and not repairable before that merge: it is a reminder for the rebase. The description orders DehnSurgeryIntersectionGraphs before this pull request, and that pull request also edits GeometricTopology: its opening overview (near line 58), which every section's fingerprint includes, and 8.5.2's own knot-equivalence paragraph, where "(proved in GeometricTopology, Part II)" becomes "(proved in DehnSurgeryIntersectionGraphs §6.2)". The entry in `goals/fingerprint-changes/GeometricTopology-3d450f31.toml` binds to the single transition `476e3cbe1d25 → 5a789ff262a9`. After that merge 8.5.2 has another fingerprint on `main` and another again on the merge of this pull request, so the goals check will report 8.5.2 as unclassified and this entry as classifying nothing. After rebasing, rerun `check_fingerprint_changes.py --base main` and put the two fingerprints it prints into the entry; the kind stays `editorial`.

## C02 — Untouched text: GeometricTopology README, §8.5.1 (line 8736): Hatcher's Theorem 1.9 is on p. 14, not p. 18

The locator "Theorem 1.9, p. 18" sends a reader of Hatcher's *Notes on Basic 3-Manifold Topology* to the page of Proposition 1.12. Theorem 1.9 (a minimal family of disjoint incompressible tori cutting a compact irreducible orientable 3-manifold into atoroidal and Seifert fibred pieces, unique up to isotopy) is stated on the page whose running head reads 14; the uniqueness proof is on p. 21. "p. 14" fixes it. The change does not touch this text, so the fix belongs in a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 8.5.2, new paragraph: no geometrization or closed hyperbolization premise | its *Needs:* ids against Layer 7 and 8.6 | needs 4.1, 4.3.4, 4.4, 4.9, 4.11, 5.1–5.2, 5.4, 6.2, 8.1–8.5.1, 8.3.1, 11.2; none is 8.6 or Layer 7; list identical to merge base | holds | none |
| 8.5.2, new paragraph: 5.4 proved in GeometricTopologyPartII §9.1 from 8.6 | GeometricTopologyPartII §§8.4, 9.1 at this head | §9.1 needs §8.4 and GeometricTopology 8.6; §8.4 doubles M̄ along ∂M̄ and applies 8.6's closed statement | holds | none |
| 5.4 cyclic surgery theorem (cited by the change) | T(2,3); unknot | T(2,3): cyclic at ∞, 5, 7; Δ(5,7) = 2 > 1, exterior Seifert, excluded; unknot: every p/q cyclic, solid torus Seifert, excluded | holds; hypothesis needed | none |
| 8.6 geometrization (cited); pinned `TauCeti.GeometrizationConjecture` | T³; S¹ × S² | T³: empty torus family, Seifert; S¹ × S²: not irreducible, outside hypothesis; 8.6 and pin both closed orientable irreducible | holds | none |
| 8.5.2 statement (section whose remark changed) | trefoil and mirror; granny and square | trefoil: groups ≅, σ = ∓2, equal up to reflection; granny/square: same group, abs. σ 4 vs 0, composite, excluded | holds | none |
| 8.5.1, Hatcher Thm 1.9 (C02) | the locator | Thm 1.9 under running head 14 (hatcher-3m lines 520, 531); running head 18 carries Prop. 1.12 (lines 682, 703) | statement right, page wrong | C02 |
| Fingerprint record of 8.5.2 (C01) | main's check on a copy of this head, base 328cbd6 | now: 1 section, 1 editorial, 0 strengthened, 0 unclassified, 0 problems; the DehnSurgeryIntersectionGraphs head edits GT lines 58 and 8806 | valid now, stale after that merge | C01 |

- Previous review (same head): no findings to repair; C01 and C02 rechecked and kept.
- Source locators checked against the text: 1 (Hatcher, Theorem 1.9: hatcher-3m lines 520, 531, 682, 703, 827).
- Seeded sample: none of its fifteen targets lies in the changed or affected passages; only 8.5.1, which 8.5.2 consumes, was opened.
- Library declarations opened: `TauCeti.GeometrizationConjecture` (TauCeti/LowDimTopology/Geometrization.lean); `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved: GeometricTopologyPartII §§8.4 and 9.1 (this head). Five other open pull requests change GeometricTopology; the DehnSurgeryIntersectionGraphs head merges with this one without conflict (trial merge) and leaves 8.5.2's *Needs:* paragraph alone.
- Dependency check: `depcheck: 52 roadmaps, 186 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 328cbd6e9868 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: exit 0, 38 `declaration uses sorry` warnings, no other message.
- Merge-base README against head: 11 layers, none removed, retitled or added; no heading or declaration changed. Pull-request text: its last paragraph describes the 8.5.2 edit and the editorial record as the head has them. Downstream-use check not run (incremental review).

Overlap check: read GeometrizationAndItsConsequences, DehnSurgeryIntersectionGraphs, GraphManifolds (scope as searched for the cyclic surgery theorem and geometrization); the cyclic surgery theorem is stated in GeometricTopology 5.4 and proved only in GeometricTopologyPartII §9.1; the statement of geometrization is GeometricTopology 8.6's on the pinned Tau Ceti declaration; nothing else the change touches is shared.

Source independence: changed passages only; 1 passage (the new paragraph of 8.5.2) compared, none shared: it is a pointer to another roadmap's sections and reproduces no source text. Arrangement not compared, since no layer is added, removed or reordered.

Research link: the edited 8.5.2 is Whitten's theorem (Topology 26, 1987) that prime knots are determined by their groups, resting on the cyclic surgery theorem of Culler–Gordon–Luecke–Shalen (Ann. of Math. 125, 1987) and JSJ theory; from the README's 5.4 and 8.5.2 references.

Scope: mainstream mathematics — classical three-manifold and knot topology. The change adds no section, target or source. The theorems it concerns are Culler–Gordon–Luecke–Shalen, Ann. of Math. 125 (1987), and Whitten, Topology 26 (1987), both confirmed through Crossref by DOI.

## Not verifiable

- The Cyclic Surgery Theorem in Culler–Gordon–Luecke–Shalen, Ann. of Math. 125 (1987): paywalled and not in the roadmap's manifest, so 5.4's untouched statement was not read against it.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside its roadmap folders flagged `goals/fingerprint-changes/GeometricTopology-3d450f31.toml`; that file is the record classifying the change to 8.5.2 as editorial, which main's README ("Changing a section") requires in the same pull request as a change to an existing section.

## Source issues

- none

## For the human reviewers

- none
