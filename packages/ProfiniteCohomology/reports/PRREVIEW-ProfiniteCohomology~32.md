# Review of ProfiniteCohomology (pull request #7247 at 05827e7)

**Verdict:** accepted

**Summary.** Accepted: no blocking findings in this incremental re-review of 0 changed folder lines since `1bef910`. The title and description accurately identify this folder's addition of Layer 14 and its overview change. One small correction in untouched text remains; there are no format notes. The earlier questions for human reviewers about the unread NSW text and Layer 14's placement remain.

## C01 — Untouched text: README.md §3.4 names superseded scalar-action instances

A reader cannot find the two instances named in `TauCetiRoadmap/ProfiniteCohomology/README.md`, lines 943–945. Neither `TauCeti.instModuleH1` nor `TauCeti.ContCohomology.instModuleZModH2` occurs at the pin. Instead, `TauCeti/RepresentationTheory/Homological/ContCohomology/LowDegree/Module.lean`, lines 162 and 215, provides `TauCeti.ContCohomology.H1.instModule` and `TauCeti.ContCohomology.H2.instModule`, including non-discrete coefficients with continuous commuting scalars. `H2ZMod.lean` explicitly uses this general construction. In a separate pull request, update the instance names and replace the proposed replacement with a citation of these existing cochain-induced actions; retain the comparison target. This pull request leaves that passage unchanged.

## Previous findings

The review of `1bef910` had no findings (R).

- C01 — not repaired: §3.4, lines 943–945, still names the two old instances and asks to replace them. The pin now supplies general cochain-induced actions; the remaining stale reference is C01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §14.2 exact sequence, cited by the PR description | Two fibres C₂; all finite groups; A = F₃ with both involutions acting by −1 | Z¹: 9 generator pairs; B¹: {(0,0),(1,1),(2,2)}; H¹: 3 classes. Sequence: F₃²/diagonal(F₃), also 3 classes. | Both give H¹ ≅ F₃ | none |

The rows for untouched statements stand as in the previous review, of `1bef910`.

- Source locators newly checked: 0; no changed passage intersects the seeded sample or changes a source locator.
- Pinned declarations opened: `H1.instModule`, `H2.instModule` in `TauCeti/RepresentationTheory/Homological/ContCohomology/LowDegree/Module.lean:162,215`; `continuousConstSMul` in `TauCeti/Topology/Algebra/ConstMulAction/ZMod.lean:30`; `smulCommClass'` in `TauCeti/Algebra/Module/ZMod/SMulCommClass.lean:42`.
- Changed supplier citations: 0. Layer 14's needs still cite only internal sections and libraries; StableSetsOfPrimes §4.1 still cites §§14.1–14.3.
- Automatic checks: every worker check passed, including the targeted build and supplier-gap check. Reruns: `depcheck: 139 roadmaps, 684 edges, 0 problem(s)`; `sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD block)`.
- Direct elaboration of `Suggested.lean`: exit 0; only two `sorry` warnings, at lines 277 and 285. Both reviewed files are regular files; the Lean file is unchanged.
- Diff: 0 folder lines since `1bef910`; against the merge base, 90 additions and 1 deletion, with no old unit removed or renumbered. The 156 editorial fingerprint entries concern overview/scope additions and agree with the unchanged old requirements. Outside the three authorized folders and record, the PR diff is empty.
- PR text: the Layer 14 bullet, overview-change sentence, dimension provisos, placement explanation and “Layer 14 takes no roadmap supplier” agree with the head. No ProfiniteCohomology Lean declaration is added or removed.
- Filed text: none found.

Overlap check: retained the previous ownership audit; reread the scopes of ProfiniteProPGroups, ArithmeticGaloisDuality and StableSetsOfPrimes. Pointed free pro-C groups belong to Tau Ceti; bundles and their general free products/cohomology belong here; arithmetic families and stable-set applications remain with the consumers. No ownership change since `1bef910`.

Source independence: changed passages only; 0 source passages compared, since the folder has no changed passages. No layer was added, removed or reordered since `1bef910`; the previous limitation concerning NSW remains.

Research link: Layer 14 supplies the free products and the isomorphism criterion in which Riemann's existence theorem for stable sets (Ivanov 2016, Thm. 5.1(B)) is stated and proved in StableSetsOfPrimes; the roadmap as a whole is the Galois-cohomology language of Neukirch–Schmidt–Wingberg (2008). Rests on the READMEs.

Scope: mainstream mathematics — the added statements are attributed to Neukirch–Schmidt–Wingberg, Cohomology of Number Fields, 2nd ed., Springer Grundlehren 323, 2008 (§4.3 and Prop. 1.6.15); venue from the publisher's catalogue, text not read; no statement is the contributor's own, and StableSetsOfPrimes uses each.

## Not verifiable

- NSW §4.3, including Def. 4.3.13, Thm. 4.3.14 and Cor. 4.3.15, and Prop. 1.6.15: settled as uncertified, with no readable cached text; source verification remains as in the previous review.

## Source issues

- none

## For the human reviewers

- Not tested: every locator of Layer 14 is to NSW, whose text could not be read; wording and arrangement of Layer 14 were not compared with NSW §4.3.
- Placement: the description says Layer 14 would belong to ProfiniteProPGroups, which is archived, and puts it here; 14.1 is group theory with no cohomology (`TauCetiRoadmap/ProfiniteCohomology/README.md`, scope item 13).
