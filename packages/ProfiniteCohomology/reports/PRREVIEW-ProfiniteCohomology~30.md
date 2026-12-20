# Review of ProfiniteCohomology (pull request #7247 at 1bef910)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 2 lines changed since `cf4f0f8`. The one change replaces "Layer 6" on the needs line of 14.2 by §1.4, which is the section that states the map 14.2 uses, so the format note of the previous review is repaired and no new problem arises. There are no findings; one small correction in untouched text is carried over and does not block. The text of NSW, the only source of Layer 14, could not be read; that is left to the human reviewers.

## C01 — Untouched text: `README.md`, §3.4, line 945, "so that it replaces them"

The sentence asks that the cochain-induced `R`-module structure replace the two pinned `ZMod n` instances, but the structure of 3.4 is introduced for discrete `M` with `[SMulCommClass G R M]`, while the pinned instance on `H²` (`TauCeti/RepresentationTheory/Homological/ContCohomology/H2ZMod.lean`) is stated for every topological module with no such hypotheses. Replacing as written would lose it on non-discrete coefficients. Ending the sentence at "is theirs" (where both are defined) would be right. This pull request does not touch the passage; it is a remark for a separate pull request.

## Previous findings

The previous review, of `cf4f0f8`, had no finding (R); its two remarks are accounted for.

- C01 — not repaired: §3.4, line 945, still reads "so that it replaces them rather than adding a second one beside them"; untouched text, C01 above.
- N01 — repaired: the needs line of 14.2 reads "§14.1; §§1.4, 10.1, 10.3–10.4 and 11.1"; no whole layer is named.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 14.2, the map `Hⁿ(G, A) → Hⁿ(G_x, A)` against §1.4 | `X` a point; `X` two points, `G_x = ℤ/2`, `c` all finite groups | point: `ω_x = id`, `map id id n = id`, the `n ≥ 2` isomorphism is the identity; two points: `ω_x : ℤ/2 → Ẑ ⋊ ℤ/2` is a continuous homomorphism, not an inclusion `S.subtype` | §1.4 (`map φ f n` for continuous `φ : H → G`, `f : res φ X ⟶ Y`) covers `φ = ω_x`, `f = id`; the subgroup form of §1.5 would need an identification first | none |
| 14.2 needs line, Layer 6 dropped | the route of 14.2: sequence, restricted sums, `cd_p`/`scd_p` bounds | corestriction, transversals, Mackey terms used: 0; maps along `ω_x`: §1.4; colimit: §10.1; long exact sequence and shifting: §§10.3–10.4; dimensions: §11.1 | nothing of Layer 6 is used | none |

The rows for untouched statements stand as in the previous review, of `cf4f0f8`.

No changed section cites another roadmap, so there is no table of supplier citations.

- Source locators checked against the text: 0 (the change touches no locator; no section of the seeded sample falls in the changed line).
- Library declarations opened at the pin: none new; §1.4 cites Mathlib `TopRep.res` and `ContinuousCohomology.map`, as before.
- Own sections on the changed needs line resolved: §§1.4, 10.1, 10.3, 10.4, 11.1 and 14.1 all exist, all earlier than 14.2, with the subjects used.
- Dependency check: `depcheck: 52 roadmaps, 176 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 504d03eb8278 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: exit 0, `sorry` the only warning (two declarations); the file is unchanged since `cf4f0f8`.
- Record against the merge base: three hunks only (one overview sentence, the new Layer 14, scope item 13); no layer or item of the README on main is removed or renumbered. The fingerprint record's entry for this roadmap ("opening material … no existing section changes", editorial) agrees with that diff.
- Pull request text against this head: the Layer 14 bullet and "Layer 14 takes no roadmap supplier" agree with the head; the changed needs line is not described there and need not be.
- Overlaps: the one other open pull request that changes this roadmap merges cleanly with this one; no id dropped, none defined only by an open revision.

Overlap check: read ProfiniteProPGroups (Completed, on main), ArithmeticGaloisDuality and StableSetsOfPrimes (this pull request); free pro-`C` groups on pointed profinite spaces are Tau Ceti's and are cited; free products of bundles and their cohomology are owned here alone; nothing shared.

Source independence: changed passages only; 0 passages compared (the change is one needs line, with no prose and no locator); no layer added, removed or reordered since `cf4f0f8`.

Research link: Layer 14 supplies the free products and the isomorphism criterion in which Riemann's existence theorem for stable sets (Ivanov 2016, Thm. 5.1(B)) is stated and proved in StableSetsOfPrimes; the roadmap as a whole is the Galois-cohomology language of Neukirch–Schmidt–Wingberg (2008). Rests on the READMEs.

Scope: mainstream mathematics — the added statements are attributed to Neukirch–Schmidt–Wingberg, Cohomology of Number Fields, 2nd ed., Springer Grundlehren 323, 2008 (§4.3 and Prop. 1.6.15); venue from the publisher's catalogue, text not read; no statement is the contributor's own, and StableSetsOfPrimes uses each.

## Not verifiable

- NSW Def. 4.3.13, Thm. 4.3.14, Cor. 4.3.15 and Prop. 1.6.15 (and the other locators of Layer 14): the text is recorded as uncertified and is not in the sources cache; in particular whether Cor. 4.3.15 is stated for pro-`p` products only, as 14.2 attributes it, was not compared.

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside its roadmap folders flagged the new file under `goals/fingerprint-changes/`; the repository's own rule for changing an existing section requires that record in the same pull request, and its entry for this roadmap matches the diff.

## Source issues

- none

## For the human reviewers

- Not tested: every locator of Layer 14 is to NSW, whose text could not be read; wording and arrangement of Layer 14 were not compared with NSW §4.3.
- Placement: the description says Layer 14 would belong to ProfiniteProPGroups, which is archived, and puts it here; 14.1 is group theory with no cohomology (`TauCetiRoadmap/ProfiniteCohomology/README.md`, scope item 13).
