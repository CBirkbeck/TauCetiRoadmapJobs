# Review of VectorBundlesAndIsocrystals (pull request #10447 at 208f5bc)

**Verdict:** accepted

**Summary.** An incremental re-review at the same head as the previous review (0 changed lines in the folder), reading the pull request's title and description as they stand now. Accepted: the description now states the conflict with the other open revision of this README and the order of repair, and every sentence of the title and description agrees with the head (the fragment `layer-7-absolute-ff` occurs 22 times at the merge base and 0 times at the head; PrismaticCohomologyPartIII §7.0 on `main` names the four `FilteredBundle` interfaces). No finding, no small correction, three format notes (two on untouched text), none blocking. Nothing is left for a human beyond the final approval.

## N01 — A stray comma in the supplier list of *Scope and ownership* (line 2052)

Removing the fragment left "PrismaticCohomologyPartIII §7.0, supplies the absolute homogeneous section ring …"; the comma before "supplies" goes.

## N02 — Untouched text: `README.md`, Layer 5, *Bounded period targets of BC maps* (line 1623): "the content is that one N serves every `Λ`" undersells the statement

This pull request does not touch the passage, so it is for a separate pull request. Uniformity over the elements of one `W(Λ)` is already the point at `Λ = C`; "one N serves every element of every `W(Λ)`" would say what is meant.

## N03 — Untouched text: `README.md`, Layer 5, *Countable inverse systems of BC objects* (line 1607): "the left heart", while LocallyAnalyticDistributions §0.0 constructs two

Untouched here, so for a separate pull request. "in either left heart" would remove the choice.

## Previous findings

The previous report had no finding (no R-numbered remark). Its other remarks:

- C01 — repaired: the description now reads "This conflicts with #4629 in the same README. Whichever merges second is rebased and removes the old fragment from the lines the other rewrote."
- N01 — not repaired: line 2052 still reads "PrismaticCohomologyPartIII §7.0, supplies the absolute homogeneous section ring". Written again as N01.
- N02 — not repaired, in untouched text: line 1623 still reads "the content is that one N serves every `Λ`". Written again as N02.
- N03 — not repaired, in untouched text: line 1607 still reads "In the left heart of nonarchimedean locally convex `ℚ_p`-spaces". Written again as N03.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Description: "Link the absolute package to PrismaticCohomologyPartIII §7.0" | the one link out of the folder to that README; the heading of §7.0 on `main` | link fragment `#70-graded-prismatic-square-and-filtered-frobenius-bundle-dictionary`; heading "7.0 Graded prismatic square and filtered Frobenius bundle dictionary" slugs to exactly that | true | none |
| Description: "§7.0, which names the four cited FilteredBundle interfaces" | §7.0's API paragraph on `main` | it lists `FilteredBundle.schemeCurve`, `analyticEquivalence`, `robbaEquivalence`, `untiltCompletion`: 4 of 4 rows of the contract table | true | none |
| Description: "Remove the obsolete fragment from the repeated prose and dependency citations" | count of `layer-7-absolute-ff` | merge base: 22; head: 0; PrismaticCohomologyPartIII on `main`: 0 | true | none |
| Description: "This conflicts with #4629 in the same README" | overlap of the two heads | content conflict in `TauCetiRoadmap/VectorBundlesAndIsocrystals/README.md`; the other open revision of this roadmap merges cleanly | true | none |
| Description: "Fingerprint, goals and section checks passed" | the fingerprint record, the section check | 5 transitions, 5 editorial, 0 unclassified, 0 problems; section check 0 findings | agrees with the runs here (the linked run was not opened) | none |
| Contract row `FilteredBundle.schemeCurve` (cited by the changed text): graded ring `⊕ B^{φ=p^n}`, Proj curve | n = 0; degree m | §7.0: `P=⊕_(m≥0)B^{φ=p^m}`, `X_FF=Proj(P)`; n=0 gives `B^{φ=1}=ℚ_p=H⁰(𝒪)` | agrees with §7.0 | none |

The rows of the previous review for untouched statements stand as in the previous review, of `208f5bc`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Layer 0, *Completed local period rings* | PrismaticCohomologyPartIII §7.0 | yes | yes: untilt completion `B_dR⁺` | fragment removed only |
| Layer 0, *Homogeneous section ring and partial schematic charts* | PrismaticCohomologyPartIII §7.0 | yes | yes: `P=⊕B^{φ=p^m}`, Proj curve | fragment removed only |
| Layer 0, *Examples* | PrismaticCohomologyPartIII §7.0 | yes | yes | fragment removed only |
| Layer 2, *Finite locally free bundles on the curve* | PrismaticCohomologyPartIII §7.0 | yes | yes: curve and bundle comparison | fragment removed only |
| Layer 2, *Annular Frobenius descent for bundles* | PrismaticCohomologyPartIII §7.0 | yes | yes: analytic comparison | fragment removed only |
| Layer 2, *Relative tilted Robba ring from curve annuli* | PrismaticCohomologyPartIII §7.0 | yes | yes: extended Robba ring | fragment removed only |
| Layer 2, *Finite projective Frobenius modules and integral models* | PrismaticCohomologyPartIII §7.0 | yes | yes: Robba comparison | fragment removed only |
| Layer 2, *Exact tensor equivalence of Robba modules and curve bundles* | PrismaticCohomologyPartIII §7.0 | yes | yes: Robba comparison with tensor and dual compatibility | fragment removed only |
| Layer 2, *Elementary algebraization at a geometric point* | PrismaticCohomologyPartIII §7.0 | yes | yes: `Proj(P)` and coherent comparison | fragment removed only |
| Layer 2, *Regular noetherian geometric curve and PID complements* | PrismaticCohomologyPartIII §7.0 | yes | yes: regularity statement | fragment removed only |
| Layer 2, *Untilts and completed local rings* | PrismaticCohomologyPartIII §7.0 | yes | yes: completed local ring | fragment removed only |
| Layer 3, *Examples* | PrismaticCohomologyPartIII §7.0 | yes | yes | fragment removed only |
| Layer 3, *Global Proj map and compatible schematic twists* | PrismaticCohomologyPartIII §7.0 | yes | yes: Proj curve and twists | fragment removed only |
| Layer 3, *GAGA for the relative schematic curve* | PrismaticCohomologyPartIII §7.0 | yes | yes: `analyticEquivalence` | fragment removed only |
| Layer 3, *Prüfer charts and coherent Frobenius correspondence* | PrismaticCohomologyPartIII §7.0 | yes | yes: torsion extension of the Robba comparison | fragment removed only |
| Layer 4, *Examples* | PrismaticCohomologyPartIII §7.0 | yes | yes | fragment removed only |

- Changed passages since `208f5bc`: none in the folder; this round read the title and description against the head and the change from the merge base `9f7510f` (44 lines of `README.md`, 22 in and 22 out; `Suggested.lean` unchanged).
- Source locators checked against the text: 0; no passage changed, so the sample falls in no changed passage.
- Library declarations opened: 0 new; the four `FilteredBundle.*` names are aliases PrismaticCohomologyPartIII §7.0 proposes, read there.
- Cross-roadmap citations resolved: PrismaticCohomologyPartIII §7.0 and the one link, against `main` at `a937f9a` (heading present, old fragment absent).
- Record: 7 layers at the merge base and at the head, none removed or retitled; no heading and no Lean declaration changed. Fingerprints: 5 transitions, all `editorial` in the record and as the check reads them; each differs from `main` only by the removed fragment after an unchanged section citation, so `editorial` is right.
- Automatic checks: all passed. Dependency check: `depcheck: 161 roadmaps, 1135 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 9f7510f0781b (CYCLE, UNRESOLVED and HELD block)`. The supplier-gap check passed.
- Elaboration of `TauCetiRoadmap/VectorBundlesAndIsocrystals/Suggested.lean`: one warning, `declaration uses sorry` at line 81. Changes outside the folder: only the pull request's own fingerprint-change record; `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: read VectorBundlesAndIsocrystalsPartII, RelativeFarguesFontaine, RelativeFarguesFontainePartII, CstConjectureForDaggerVarieties and PadicHodgeTheory; nothing shared: the change adds no object. Two other open pull requests change this roadmap: one merges cleanly, one conflicts, and the description now states the order.

Source independence: changed passages only. No passage changed since the previous review; the 22 lines the pull request changes hold citations of another roadmap and no source passage, so 0 passages against 0 sources, none shared. Largest share FS, as in the previous review. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–6 are the vector-bundle, Banach–Colmez and family foundations of Fargues–Scholze's geometrization of local Langlands (2021, Ch. II) and of Fargues–Fontaine's classification (Astérisque 406, 2018); Layer 5's classical category is that of Colmez–Nizioł. This rests on the README's summary and references.

Scope: mainstream mathematics — Fargues–Fontaine, Astérisque 406 (SMF, 2018; publisher's page); Caraiani–Scholze, Annals of Math. 186 (2017; journal page); Colmez–Nizioł, Duke Math. J. 174 (2025; arXiv journal reference); Fargues–Scholze, accepted preprint. No cited author is the pull request's author; the change is a correction and adds no target.

## Filed text

Filed text: none found.

## Not verifiable

- The workflow run the description links to: not opened; the fingerprint, dependency and section checks were run here instead.

## Source issues

- none

## For the human reviewers

- none
