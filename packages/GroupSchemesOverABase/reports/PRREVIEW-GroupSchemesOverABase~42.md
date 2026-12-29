# Review of GroupSchemesOverABase (pull request #9810 at 49522a4)
**Verdict:** accepted

**Summary.** Accepted: no mathematical finding remains in this unchanged folder. The description repairs the previous incorrect supplier-addition claim and accurately identifies the new §5.6 theorem over an arbitrary base. Two small corrections remain in untouched text and belong in a separate pull request; there are no format notes or additional questions for human reviewers.

## C01 — Untouched text: the README's layer guide and Lean headline list omit multiplication targets

The guide in `TauCetiRoadmap/GroupSchemesOverABase/README.md`, line 54, says Layer 4 “ends with Perrin's approximation”, although §4.10 follows. The headline list in `TauCetiRoadmap/GroupSchemesOverABase/Suggested.lean`, lines 17–33, omits the multiplication theorems stated at the file's end. A separate pull request would extend these summaries to cover §§4.10 and 5.6. These passages are unchanged by this pull request.

## C02 — Untouched text: supplier lists in Layer 6 and §7.4 omit section signs

In `TauCetiRoadmap/GroupSchemesOverABase/README.md`, lines 1167–1168 and 1238, unsigned ids in supplier lists can be read as this roadmap's own, losing supplier edges. A separate pull request would use `ReductiveGroups §§8.1, 9B and ReductiveGroups Layer 9D`, `SchubertGeometry §§S3 and S7`, `EquivariantIntersectionTheory §§1.1 and 1.3`, and `ReductiveGroups §§8.2, 9B`. These lines are outside this pull request's changes.

## Previous findings

- R01 — repaired: the earlier repair remains at `Suggested.lean` lines 431–438: arbitrary `S`, smooth commutative `G`, and `IsUnit` of the integer in global functions; README §5.6 names the theorem.
- Previous C01 — repaired: the description lists three supplier additions and places tangent modules in AbelianDualityAndLifting §1.1(g), citing JetSchemesAndArcSpaces; it no longer claims a SchemeAndStackFoundations addition.
- Previous C02 — not repaired: the unchanged guide and headline list remain incomplete; carried as C01 above for a separate pull request.
- Previous C03 — not repaired: the unchanged supplier lists remain unsigned; carried as C02 above for a separate pull request.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §5.6, cited by the description: étale multiplication over any base | `G = 𝔾_m`, `A = 𝔽₃[ε]/(ε²)`, `n = 2`, further square-zero parameter `δ` | `(u+aδ)² = u²+2uaδ`; all 54 pairs `(u,b) ∈ A× × A` have exactly one solution of `2ua=b` | Unique infinitesimal lifts on a nonreduced base; `2⁻¹=2` | none |
| §5.6 unit hypothesis, negative control | Same `A`, `G`, `n = 3` | `(u+aδ)³=u³`; derivative zero: 9 solutions for correction `b=0`, 0 for `b=1`; `3=0` is not a unit | Failed lifting is excluded by the stated hypothesis | none |

The rows for untouched statements stand as in the previous review, of `323d26a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.6 | SchemeAndStackFoundations §3.8 | yes, on main | yes: invariant differentials over any base | README lines 7402–7412 |
| 5.6 | SchemeAndStackFoundations §4.1 | yes, on main | yes: smooth lifting torsors and the formal étaleness criterion | README lines 7468–7505 |

- Increment: 0 changed folder lines; no pin or fingerprint-record change since `323d26a`; no seeded source target falls in changed passages.
- PR text: the supplier-additions paragraph matches the base diff: one new §5.6, one appended theorem, supplier and consumer entries; no removed layer or declaration. The standalone gate reproduces the validation paragraph’s three outside-folder warnings.
- Supplier and consumer citations: 2 supplier sections reopened on main; AbelianDualityAndLifting §2.3 and its supplier contract still cite §5.6 at the same generality.
- Elaboration: direct `lake env lean` succeeded with 29 `sorry` warnings only; the supplied elaborated signature of §5.6 retains smoothness and invertibility over arbitrary `S`.
- Automatic checks: all worker-scoped checks passed, including the targeted build, dependency check, section check and supplier-gap check; the standalone gate reported only 3 outside-folder warnings for the explicitly included AbelianDualityAndLifting files.
- Independent dependency and section checks: `depcheck: 168 roadmaps, 1164 edges, 0 problem(s)`; `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD block)`.
- Fingerprints and scope: the same 6 editorial transitions concern only Dependencies explicitly scoped to §5.6; `core = true`; no changes outside the four declared folders and fingerprint record.
- Filed text: none found.

Overlap check: the previous audit read ReductiveGroups, PurityForFlatCohomology and ReductiveGroupsPartIII; its ownership conclusions stand, with no changed target to audit anew. No cited id is newly dropped. The description retains the order #8589 before #9810 for the shared GroupSchemesOverABase folder.

Source independence: changed passages only; 0 changed roadmap passages, 0 new source locators, 0 source comparisons required. No layer was added, removed or reordered since `323d26a`; the previous arrangement audit stands.

Research link: §5.6 extends the field multiplication theorem to the relative group-scheme theory of Demazure–Grothendieck (SGA 3, 1970). Conrad (2014), p. 269, uses its differential calculation in reductive structure theory. The README and AbelianDualityAndLifting §2.3 identify its further use in isogeny theory.

Scope: mainstream mathematics — §5.6 is the relative form of the field theorem 4.10. Its key step is in Conrad, *Reductive group schemes* (Société mathématique de France, 2014; the copyright line read on the author's copy). The roadmap rests on SGA 3 (Springer LNM 151–153, 1970, as its references give it). No cited author matches the pull request's author.

## Not verifiable

- none within this incremental review; unchanged seeded targets were not reopened.

Automatic checks set aside as false positives: the standalone gate’s warnings about the three AbelianDualityAndLifting files; that folder is explicitly part of this pull request and has its own review. The worker-scoped checks reported no failures.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
