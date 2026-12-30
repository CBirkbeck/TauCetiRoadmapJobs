# Review of VectorBundlesAndIsocrystals (pull request #10447 at 208f5bc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 44 changed lines since `9f7510f`. Accepted: the 22 replaced lines only drop the fragment `layer-7-absolute-ff` from citations of PrismaticCohomologyPartIII §7.0 and re-point one link to that section's heading; §7.0 on `main` exists, has no anchor of the old name, and states each of the four interfaces as the contract table uses them, and the five fingerprint changes are editorial as recorded. No finding; one small correction (the change conflicts with another open revision of this README and the description gives no order) and three format notes, two of them on untouched text. Nothing is left for a human beyond the final approval.

## C01 — The change conflicts with the other open revision of this README, and the description states no order

Pull request #4629 (the division of the large layers into sections) rewrites the same `*Needs:*` lines, and a trial merge of the two heads ends in a content conflict in `TauCetiRoadmap/VectorBundlesAndIsocrystals/README.md`. That head still carries the old fragment on 22 lines, so whichever merges second must redo this repair on the other's text. A sentence in the description would settle it, for example: "Conflicts with #4629 in this README; the one that merges second is rebased and removes the fragment from the lines the other rewrote."

## N01 — A stray comma in the supplier list of *Scope and ownership* (line 2052)

Removing the fragment left "PrismaticCohomologyPartIII §7.0, supplies the absolute homogeneous section ring …"; the comma before "supplies" goes.

## N02 — Untouched text: `README.md`, Layer 5, *Bounded period targets of BC maps* (line 1623): "the content is that one N serves every `Λ`" undersells the statement

Carried from the previous review; this pull request does not touch the passage, so it is for a separate pull request. Uniformity over the elements of one `W(Λ)` is already the point at `Λ = C`; "one N serves every element of every `W(Λ)`" would say what is meant.

## N03 — Untouched text: `README.md`, Layer 5, *Countable inverse systems of BC objects* (line 1607): "the left heart", while LocallyAnalyticDistributions §0.0 constructs two

Carried from the previous review; untouched here, so for a separate pull request. "in either left heart" would remove the choice.

## Previous findings

The previous report (of another pull request's head) had no finding and no small correction.

- N01 — not repaired, in untouched text the change does not affect: line 1623 still reads "the content is that one N serves every `Λ`". Written again as N02.
- N02 — not repaired, in untouched text the change does not affect: line 1607 still reads "In the left heart of nonarchimedean locally convex `ℚ_p`-spaces". Written again as N03.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Contract row `FilteredBundle.schemeCurve`: graded ring `⊕ B^{φ=p^n}` = `⊕ H⁰(X_F,𝒪(n))`, regular noetherian Proj curve of dimension one | n = 0, 1; sign of the twist | §7.0: `P=⊕_(m≥0)B^{φ=p^m}`; degree m is `H⁰(Y/φ^Z,O(m))`, `O(m)` with Frobenius `p^(−m)φ`, so sections have eigenvalue `p^m`; n=0 gives `B^{φ=1}=ℚ_p=H⁰(𝒪)` | agrees with §7.0, which proves regularity and dimension one | none |
| Contract row `analyticEquivalence`: coherent GAGA, restricted to bundles | coherent versus locally free; a torsion sheaf | §7.0: chartwise comparison of coherent sheaves on `X_FF` with φ-equivariant coherent sheaves on `Y`; torsion objects retained | agrees | none |
| Contract row `robbaEquivalence`: finitely presented Frobenius modules for coherent sheaves, finite projective for bundles | bundle; torsion sheaf | §7.0: finite projective φ-modules over the extended Robba ring ↔ bundles; torsion extension to finitely presented modules with invertible linearization | agrees | none |
| Contract row `untiltCompletion`: completion at the marked untilt is `B_dR⁺(C₀)` | the point ∞ | §7.0: completion of `X_FF` along the untilt divisor ∞, identified with `B_dR⁺` of PadicPeriodRings §3.1 | agrees | none |
| The re-pointed link `#70-graded-prismatic-square-and-filtered-frobenius-bundle-dictionary` | heading of §7.0 on `main`; the old name | heading "7.0 Graded prismatic square and filtered Frobenius bundle dictionary" slugs to exactly this; `layer-7-absolute-ff` occurs 0 times in PrismaticCohomologyPartIII's README | link resolves; old fragment named nothing | none |
| Fingerprint record: Layer0, Layer2, Layer3, GAGA, Layer4 all `editorial` | each of the 16 changed `*Needs:*` lines, base against head | every difference is the removal of ` / layer-7-absolute-ff` after `PrismaticCohomologyPartIII §7.0`; no hypothesis, conclusion or cited section changes | editorial is right | none |
| Description: "§7.0, which names the four cited FilteredBundle interfaces"; "Remove the obsolete fragment" | §7.0's API paragraph; count of the fragment at head | §7.0 lists `schemeCurve`, `analyticEquivalence`, `robbaEquivalence`, `untiltCompletion`; fragment: 22 occurrences at base, 0 at head | agrees | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Layer 0, *Completed local period rings* | PrismaticCohomologyPartIII §7.0 | yes | yes: untilt completion `B_dR⁺` | fragment removed only |
| Layer 0, *Homogeneous section ring and partial schematic charts* | PrismaticCohomologyPartIII §7.0 | yes | yes: `P=⊕B^{φ=p^m}`, Proj curve | fragment removed only |
| Layer 0, *Examples* | PrismaticCohomologyPartIII §7.0 | yes | yes | fragment removed only |
| Layer 2, *Finite locally free bundles on the curve* | PrismaticCohomologyPartIII §7.0 | yes | yes: curve and bundle comparison | fragment removed only |
| Layer 2, *Annular Frobenius descent for bundles* | PrismaticCohomologyPartIII §7.0 | yes | yes: analytic comparison | fragment removed only |
| Layer 2, *Relative tilted Robba ring from curve annuli* | PrismaticCohomologyPartIII §7.0 | yes | yes: extended Robba ring, norm coordinates | fragment removed only |
| Layer 2, *Finite projective Frobenius modules and integral models* | PrismaticCohomologyPartIII §7.0 | yes | yes: Robba comparison | fragment removed only |
| Layer 2, *Exact tensor equivalence of Robba modules and curve bundles* | PrismaticCohomologyPartIII §7.0 | yes | yes: Robba comparison with tensor and dual compatibility | fragment removed only |
| Layer 2, *Elementary algebraization at a geometric point* | PrismaticCohomologyPartIII §7.0 | yes | yes: `Proj(P)` and coherent comparison | fragment removed only |
| Layer 2, *Regular noetherian geometric curve and PID complements* | PrismaticCohomologyPartIII §7.0 | yes | yes: regular noetherian of dimension one | fragment removed only |
| Layer 2, *Untilts and completed local rings* | PrismaticCohomologyPartIII §7.0 | yes | yes: completed local ring at each closed point | fragment removed only |
| Layer 3, *Examples* | PrismaticCohomologyPartIII §7.0 | yes | yes | fragment removed only |
| Layer 3, *Global Proj map and compatible schematic twists* | PrismaticCohomologyPartIII §7.0 | yes | yes: Proj curve and twists | fragment removed only |
| Layer 3, *GAGA for the relative schematic curve* | PrismaticCohomologyPartIII §7.0 | yes | yes: `analyticEquivalence` | fragment removed only |
| Layer 3, *Prüfer charts and coherent Frobenius correspondence* | PrismaticCohomologyPartIII §7.0 | yes | yes: coherent and torsion Robba comparison | fragment removed only |
| Layer 4, *Examples* | PrismaticCohomologyPartIII §7.0 | yes | yes | fragment removed only |
| Completed local period rings | AdicSpacesPartII §R0.1a | yes | yes: adic rings of finite ideal type and their completions | untouched citation, on `main` |
| Completed local period rings | PadicHodgeTheory §§7.5, 0.2 and 0.3 | yes | yes: relative period rings and chartwise `B_dR⁺`; theta ideal, de Rham filtration, Fontaine's `t` | untouched citation, on `main` |
| Completed local period rings | PadicPeriodRings §§3.1, 3.2 and 3.3 | yes | yes: de Rham completion, its topology, associated graded | untouched citation, on `main` |
| Homogeneous section ring and partial schematic charts | AdicSpacesPartIII §§R3.1, R3.2, R3.3, R3.4 and R3.5 | yes | yes: acyclicity, Kiehl glueing, quasi-Stein spaces, bundles on sheafy Tate affinoids | untouched citation, on `main` |
| Homogeneous section ring and partial schematic charts | PadicHodgeTheory §7.5 | yes | yes: graded ring `⊕C̃^(φᵈ=pⁿ)` and its Proj, chartwise | untouched citation, on `main` |
| Homogeneous section ring and partial schematic charts | SchemeAndStackFoundations §0.3 | yes | yes: Proj and its base change | untouched citation, on `main` |
| Bundles, annuli and derived cohomology | AdicSpacesPartIII §§R3.1, R3.2, R3.3, R3.4 and R3.5 | yes | yes: finite modules, glueing, quasi-Stein, vector bundles | untouched citation, on `main` |
| Bundles, annuli and derived cohomology | DiamondsAndVStacks §§D2.7 and D2.8 (cited as D2 / v-descent-of-functions, D2 / higher-v-acyclicity) | yes | yes: `O` a v-sheaf; higher v-acyclicity on affinoid perfectoids | untouched citation, on `main` |
| Bundles, annuli and derived cohomology | PadicHodgeTheory §§7.5 and 7.6 | yes | yes: relative Robba carriers; two-term Frobenius complex `[M→M]`, `φᵈ−1` | untouched citation, on `main` |
| Bundles, annuli and derived cohomology | SchemeAndStackFoundations §§0.3, 0.4, 1.1, 1.24, 2.2, 2.5, 2.18, 3.3 and 3.4 | yes | yes: Proj, direct images, descent, semilinear automorphisms, Čech and Leray, derived quasi-coherent categories, degrees, Picard | untouched citation, on `main` |
| The geometric curve and its local rings | AdicSpacesPartIII §§R3.1, R3.2, R3.3, R3.4 and R3.5 | yes | yes: as above | untouched citation, on `main` |
| The geometric curve and its local rings | PerfectoidSpaces Layers P1, P2 and P3 (cited as P1–P3) | yes | yes: untilts by primitive ideals, perfectoid spaces, almost purity | untouched citation, on `main` |
| The geometric curve and its local rings | SchemeAndStackFoundations §§0.3, 0.4, 2.18, 3.3 and 3.4 | yes | yes: Proj, coherent modules, degrees and Picard groups on curves | untouched citation, on `main` |
| Positive twists and the global schematic comparison | AdicSpacesPartIII §§R3.1, R3.2, R3.3, R3.4 and R3.5 | yes | yes: as above | untouched citation, on `main` |
| Positive twists and the global schematic comparison | SchemeAndStackFoundations §§0.3, 0.4, 2.2, 2.5, 2.18, 3.3 and 3.4 | yes | yes: Proj, direct images, Čech cohomology, derived categories, degrees | untouched citation, on `main` |
| Robba topology, coherent modules and group actions | SchemeAndStackFoundations §§0.3, 0.4, 2.18, 3.3 and 3.4 | yes | yes: Proj and coherent modules on it | untouched citation, on `main` |

- Changed passages: 22 lines of `README.md` (16 `*Needs:*` lines, one bullet and one paragraph of *Scope and ownership*, four rows of the contract table); `Suggested.lean` unchanged.
- Source locators checked against the text: 0; the change adds or alters none, and none of the fifteen sampled items lies in a changed or affected passage.
- Library declarations opened: 0 new; the four `FilteredBundle.*` names are PrismaticCohomologyPartIII §7.0's aliases, read there, not declarations of this roadmap or of the pins.
- Cross-roadmap citations resolved: 16 citations of PrismaticCohomologyPartIII §7.0 and the one link, against `main` at `fa692a5`. The 16 further rows are the other supplier citations of the six sections that hold changed `*Needs:*` lines, one row per section and supplier; the change leaves them as they are on `main`, and each cited heading was opened there.
- Record: 7 layers at the merge base and at the head, none removed or retitled; no heading and no Lean declaration changed.
- Automatic checks: all passed. Dependency check: `depcheck: 165 roadmaps, 1155 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 9f7510f0781b (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/VectorBundlesAndIsocrystals/Suggested.lean`: one warning, `declaration uses sorry` at line 81. The file is unchanged, so the one-tactic probe was not rerun. Changes outside the folder: only the pull request's own fingerprint-change record; `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: read VectorBundlesAndIsocrystalsPartII, RelativeFarguesFontaine, RelativeFarguesFontainePartII, CstConjectureForDaggerVarieties and PadicHodgeTheory; nothing shared: the change adds no object. Two other open pull requests change this roadmap: one merges cleanly, one conflicts (C01).

Source independence: changed passages only. 22 changed lines compared; they hold citations of another roadmap and no source passage, so 0 passages against 0 sources, none shared. Largest share FS, as in the previous review. No layer was added, removed or reordered, so the arrangement was not compared.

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
