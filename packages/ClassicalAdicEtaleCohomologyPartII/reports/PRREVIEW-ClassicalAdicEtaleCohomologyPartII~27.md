# Review of ClassicalAdicEtaleCohomologyPartII (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains, and the PR description accurately covers this folder's citation-only changes. There are two carried small corrections in text inherited from main, for a separate pull request, and no format notes. The fingerprint classifications could not be verified; there is no new question for human reviewers.

## C01 — Untouched text: README supplier contracts, lines 1224–1334, retain ten inherited supplier gaps

The contracts in `TauCetiRoadmap/ClassicalAdicEtaleCohomologyPartII/README.md` still request inputs rather than cite their statements: valuation-formal-proper-mapping, finite-formal-quotients and polystable-uniformization-zigzag from AdicSpacesPartIII; finite-branched-covers and proper-generic-smoothness from AdicSpacesPartV; valuation-upper-shriek, valuation-duality-amplitude and valuation-canonical-reflexivity from SchemeAndStackFoundations; general-nearby-coherence and integral-toric-field-extension from PadicHodgeTheory. The ten contract lines are identical at the merge base and this head.

As in the previous review, a separate pull request would state each input in its supplier's appropriate layer and cite its section, or state it here if special to this roadmap. This PR is not asked to change these inherited contracts.

## C02 — Untouched text: README citation lists at lines 494, 1110 and 1170 lack plural section signs

The Dependencies of Layer 2 and Layer 7 and the *Needs:* of §7.4 in `TauCetiRoadmap/ClassicalAdicEtaleCohomologyPartII/README.md` retain the three lists identified previously. Their singular or bare openers can cause the dependency parser to lose subsequent ids. All three lines are identical at the merge base.

In a separate pull request, write “AInfCohomology §§AI.0:integral.1, AI.1 and AI.4.1”, “AdicSpacesPartV §§RZ.5, RZ.2, RZ.4 and RZ.0” and “AdicSpacesPartV §§RZ.0, RZ.1, RZ.2, RZ.4 and RZ.5”, retaining the surrounding explanations.

## Previous findings

- No R-numbered findings: the review of `a634f00` accepted this folder.
- C01 — not repaired: the ten supplier contracts still say “must provide”; unchanged from main and carried as C01, not blocking.
- C02 — not repaired: the three citation lists at lines 494, 1110 and 1170 are unchanged from main; carried as C02, not blocking.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Compactification input cited by §§0.3 and 1.1: AdicCoefficientsAndComparisons §L2.5 | Y=Spec 𝔽₂; B=C=Y⊔Y; first-component interior; u=id, v=fold | Equalizer ring: (𝔽₂×𝔽₂)/(0×𝔽₂)=𝔽₂. Both composites send 0↦0; inverse-image interior={0}=source interior. | Equalizing inclusion is strict and finitely presented | none |

The rows for untouched statements stand as in the previous review, of `a634f00`. No section or supplier citation changed since that head, so no new supplier-citation table is required.

- Incremental change: 0 lines; merge-base change: five README line replacements, no section, layer, target, source, supplier or Lean declaration added or removed. No file lies outside the PR's declared folders and fingerprint record.
- Source sample: 0 newly applicable locators; none of the seeded targets changed. No new library declaration required inspection or a one-tactic probe.
- Citations: reopened AdicCoefficientsAndComparisons §§L2.4–L2.5, which retain the old labelled compactification targets; the eight supplied elaborated signatures agree with the unchanged Lean file, including the prime hypothesis.
- Automatic checks: the worker's checks all passed. The standalone rerun passes all reported checks except its outside-folder check, addressed below; no new supplier gap. Dependency output: `depcheck: 179 roadmaps, 1079 edges, 0 problem(s)`. Section output: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Targeted build and direct `lake env lean` elaboration both pass; the only warning is `declaration uses sorry` at Suggested.lean line 89.
- PR text: “In the other changed READMEs only citations change, or names and numbers that belong to one” covers this folder's compactification citations, removed extraction-line locators and revised References sentence. The stated 91 READMEs, 15 Suggested.lean files and one classification file match Git.
- Metadata: `core = true`; both reviewed files are regular files.
- Filed text: none found.

Overlap check: reread the scopes of ClassicalAdicEtaleCohomology, AInfCohomology and AdicSpacesPartV; ownership is unchanged from `a634f00`: classical sites and coefficients, single-block semistable towers, and rigid Zariski geometry/resolution respectively. No newly changed passage affects these boundaries. The overlap data list no dropped cited id; the other shared-folder PR (#6810) merges cleanly. The competing additions in other folders have their own reviews and the description already says the second to merge renumbers them and their citations.

Source independence: changed passages only; 0 changed roadmap passages and 0 new source comparisons. Largest locator share remains Z as recorded previously; no layer was added, removed or reordered, so the arrangement comparison stands.

Research link: Layers 0–5 develop the mod-p and p-adic Poincaré duality for smooth proper rigid spaces of Zavyalov (2021, Z); Layer 7 the Zariski-constructible proper pushforward and base change of Bhatt–Hansen (2021, BH); §7.7 serves Heuer (2025, H). Rests on the README summary and on Z and AC as read.

Scope: mainstream mathematics — arithmetic geometry; the duality headlines are Zavyalov, Annals of Mathematics 201 (2025), 647–773 (journal page read); base change is Bhatt–Hansen, read as arXiv:2101.09759v2, journal not verified; no cited author is the pull request's author; rests on ClassicalAdicEtaleCohomology on main.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: the worker could not construct the merge because the head conflicts with its target branch; no classification kind was inferred or checked.
- H remains settled as uncertified; its text and the printed page of Proposition 2.18 were not read.
- BH's journal venue remains unverified, as in the previous review.

Automatic checks set aside as false positives: the rule against changes beyond the declared scope flags 103 files, but all belong to this PR's explicitly declared other folders or its fingerprint record, so none is an unauthorized change.

## Source issues

- none

## For the human reviewers

- none

