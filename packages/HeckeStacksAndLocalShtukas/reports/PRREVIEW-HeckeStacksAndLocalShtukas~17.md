# Review of HeckeStacksAndLocalShtukas (pull request #4629 at ff00df2)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 100 changed lines since `b25317f`. The change replaces 50 citations of AutomorphicGaloisRepresentationsPartII Layer AG2.6 by its sections §§AG2.6.11–AG2.6.14 and alters nothing else in the folder; each of the 50 lines was read against the four sections, the dependency check, the section check and the elaboration of `Suggested.lean` were run again, and the pull request's description was read against this head. Both small corrections of the previous review are repaired, and every re-pointed citation lands on the section that states what is used. Accepted, with no finding, no small correction and no format note; one question about untouched text is carried over, and nothing is left for a human to decide.

## Questions for the author

- Untouched text (README, HS4.2, the last-but-one Check, line 2345, of which this change alters only the cited ids). The Check says the raw composite `annihilate′_V∘(γ,1)∘create_V` of `V ↦ T_V` acts on `χ` by `2`; the Check of AutomorphicGaloisRepresentationsPartII §AG2.6.13 on the same instance (`ℚ₁₁`, `ℓ=5`, `χ(11)=2`) gives `2⁻¹=3` for the raw action and `2` only for the normalized one. The README states the disagreement openly and both texts are on `main`. Which value is right? I could not decide it: the proof of FS Theorem IX.7.2 (p. 336) supports this README's direction `d ↦ d+1` for `G_m`, while the labelling of the target of `T_μ` by `B(G,μ)` in FS §IX.3 (p. 324) is what the supplier reads the other way. One of the two Checks should be corrected in a separate pull request.

## Verified sound

Previous review (at `1fc077c`), finding by finding:

- C01 (Downstream consumers named §AG2.6.12 as owner of the spectral action): repaired. Line 2570 now reads “AutomorphicGaloisRepresentationsPartII §AG2.6.13, on the Hecke functor of §AG2.6.12 that this roadmap imports”.
- C02 (nine citations of one section's object still cited the layer, against the description's sentence): repaired. The nine are now section citations (lines 182, 236, 597, 1223, 2313, 2345 twice, 2367, 2429), with the ids that review named; the only remaining bare `AG2.6` (line 2741, “the four AG2.6 sections”) names the layer of four sections it then lists, and the description's sentence “Citations elsewhere of a single section's title or object name that section” holds for this folder.

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| HS0.1 ll.164, 176, 182: `Hck^I_G` is §AG2.6.12's `HeckeModification`, on §AG2.6.11's curve | supplier §§AG2.6.11, AG2.6.12 | `HeckeModification` occurs in §AG2.6.12 only; §AG2.6.11 has curve and degree-one divisors | agree |
| HS0.2 ll.214, 229, 236: bounded pieces | `G_m`, `μ=1` | supplier §AG2.6.12: `E₂=E₁(D)`; README convention `L(−D)↪L` of type 1: `E₂=E₁(D)` | agree |
| HS1.2 ll.584, 591, 597: `T_V` on `D_lis` is `HeckeFunctor` | `G_m`, `V=χ_1` | README: degree `d↦d+1`; supplier §AG2.6.12 Check `T_1`: `d↦d+1` | agree |
| HS1.3, HS1.4, HS1.5 (headline), HS1.7, HS1.9 (headline): fusion, lisseness, adjunctions, duality, Weil action | supplier §AG2.6.12 | fusion, coalescence, “lisse after pullback”, two adjunctions, duality, coherent Weil actions and the coCartesian family all stated in §AG2.6.12 | agree |
| HS1.5 on `G_m` | `χ_{±1}` | `T_1∘T_{−1}≅T_𝟙`; inverse equivalences are two-sided adjoints | as stated |
| HS2.9 ll.1201, 1210, 1223 and HS2.10 l.1255: `localShimuraTower` | `G_m`, `μ=1` | README: nonempty iff `v_π(b)=−1`; supplier §AG2.6.14 Check: nonempty exactly at `b=π⁻¹` | agree |
| HS3.4 ll.1925, 1935: Hecke realization and `[d](d/2)` | `G_m`, `μ=±1` | `d_μ=0`, shift trivial; supplier §AG2.6.14: `c-Ind_U^{K^×}Λ` in degree 0 on both sides; `HeckeFunctor` in §AG2.6.12 | agree |
| HS3.5 l.1961 (headline): compact for pro-`p` level | `G_m`, `K=ℤ_p^×`, `ℓ∣p−1` | `H^i(μ_ℓ,𝔽_ℓ)≠0` for all `i`: not compact; supplier §AG2.6.14 claims pro-`p` only | agree |
| HS3.8 l.2058: adjoint formula | `GL₂`, `μ=(1,0)` | `−w₀(1,0)=(0,−1)`; supplier §AG2.6.14: `i₁*T_{μ^∨}(Ri_{b*}ρ)` | agree |
| HS4.1 ll.2233, 2263: descended finite-set family | supplier §AG2.6.12 | coCartesian monoidal family there, not in §AG2.6.13 | agree |
| HS4.2 l.2313: `excursionOperator` | supplier §AG2.6.13 | declared in §AG2.6.13 only | agree |
| HS4.2 Check l.2345: arithmetic and quotation | `ℚ₁₁`, `ℓ=5`, `χ(11)=2` | `2·3=6≡1 mod 5`, so `2⁻¹=3`; supplier Check: normalized `2`, raw `3`, as quoted | quotation exact; values disagree (question) |
| HS4.3 l.2367, HS4.5 l.2429: geometric spectral action | supplier §AG2.6.13 | `geometricSpectralAction` 3 occurrences, all in §AG2.6.13 | agree |
| HS4.7 ll.2547, 2552: finite wild level | supplier §AG2.6.13 | “wild level” 4 occurrences, all in §AG2.6.13; Hecke functor in §AG2.6.12 | agree |
| Downstream consumers l.2570 | §AG2.6.12 against §AG2.6.13 | spectral action, excursions, `Z_spec`, wild levels in 13; functor in 12 | agree (C01 repaired) |
| Scope ll.2592, 2625 | §§AG2.6.11–14 | 13 for the parameter stack; 11, 12, 14 for curve, stacks and functor, tower | agree |
| Contracts ll.2779–2783 | supplier headings | AG2.6.11–AG2.6.14 carry these four titles on `main` and at this head (texts identical) | agree |
| HS1.0 (headline, seeded): integral tensor generator | `Ĝ=G_m`, `Q=1` | `U=χ_1⊕χ_{−1}`: `χ_k` is a summand of `U^{⊗|k|}`; `χ_1` alone reaches only `k≥0` | as stated |
| HS1.1 (seeded): solid-dual Demazure generation | where HS1.4 cites it | bold unit at l.535 inside HS1.1; HS1.4 *Needs:* names §HS1.1 and it | present |

Downstream use: not run (a review of a change; no statement changed).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| HS0.1 | AutomorphicGaloisRepresentationsPartII §§AG2.6.11, AG2.6.12 | yes | yes | curve and divisors; `HeckeModification` |
| HS0.1 | RelativeFarguesFontaine §§7.0–7.7, 3.1–3.9, 4.6–4.13; GeometricSatakeAndFusion GS0; BunGAndNewtonStrata §§2.8, 2.11–2.23 | yes | yes | items unchanged; BunGAndNewtonStrata headings 2.8, 2.11, 2.23 read at this head (seeded) |
| HS0.2 | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | bounded pieces |
| HS0.2 | GeometricSatakeAndFusion GS0; RelativeFarguesFontaine §§7.0–7.7; DiamondsAndVStacks D3, D4 | yes | yes | items unchanged |
| HS0 Dependencies | AutomorphicGaloisRepresentationsPartII §§AG2.6.11, AG2.6.12 | yes | yes | as HS0.1 |
| HS0 Dependencies | RelativeFarguesFontaine Layers 0–4, 6–7; BunGAndNewtonStrata Layers 0–4; GeometricSatakeAndFusion GS0–GS3; DiamondsAndVStacks D3–D5; VectorBundlesAndIsocrystals Layer 5; DiamondSixOperations S4 | yes | yes | items unchanged; BunGAndNewtonStrata Layers 0–4 present (seeded) |
| HS1.2 | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | `HeckeFunctor` |
| HS1.2 | VStackSheavesAndLisseCategories VS2, VS3; GeometricSatakeAndFusion GS3 | yes | yes | unchanged; VS layers present (seeded) |
| HS1.3 | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | fusion, coalescence, monoidality |
| HS1.3 | VStackSheavesAndLisseCategories VS2; GeometricSatakeAndFusion GS4 | yes | yes | unchanged |
| HS1.4 | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | lisse values after pullback |
| HS1.4 | GeometricSatakeAndFusion GS0, GS1; VStackSheavesAndLisseCategories VS2–VS4; ReductiveGroups Layer 9 | yes | yes | unchanged |
| HS1.5 | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | both adjunctions, compact preservation |
| HS1.5 | EnhancedDerivedSheaves E5:presentability | yes | yes | unchanged |
| HS1.7 | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | duality |
| HS1.7 | GeometricSatakeAndFusion GS4; VStackSheavesAndLisseCategories VS2, VS3, VS5 | yes | yes | unchanged |
| HS1.9 | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | coherent Weil actions |
| HS1.9 | ClassFieldTheory §4 Layer 9; ReductiveGroups Layer 9; GeometricSatakeAndFusion GS4; VStackSheavesAndLisseCategories VS1, VS2, VS4 | yes | yes | unchanged |
| HS1 Dependencies | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | as HS1.2–HS1.9 |
| HS1 Dependencies | GeometricSatakeAndFusion GS1–GS4; LanglandsParameterStacks §4.1; VStackSheavesAndLisseCategories VS0–VS5; SmoothRepresentationsOfLocalGroups SR.0d–SR.3; EnhancedDerivedSheaves E5:abstract, E5:presentability; ClassFieldTheory §4 Layer 9; ReductiveGroups Layer 9 | yes | yes | unchanged; VS0–VS5 present (seeded) |
| HS2.9 | AutomorphicGaloisRepresentationsPartII §AG2.6.14 | yes | yes | `localShimuraTower` |
| HS2.9 | RelativeFarguesFontaine; GeometricSatakeAndFusion GS0; BunGAndNewtonStrata §§2.8, 2.11–2.23; DiamondsAndVStacks D5; VectorBundlesAndIsocrystals Layer 5 | yes | yes | unchanged |
| HS2.10 | AutomorphicGaloisRepresentationsPartII §AG2.6.14 | yes | yes | tower, actions, period map |
| HS2.10 | EndoscopicTransferAndUnitaryTraceComparison §12.17; GeometricSatakeAndFusion GS0; DiamondsAndVStacks D6; AdicEtaleGeometry A2; AdicSpacesPartII R0 | yes | yes | unchanged |
| HS2 Dependencies | AutomorphicGaloisRepresentationsPartII §AG2.6.14 | yes | yes | |
| HS2 Dependencies | the fourteen other items of the line | yes | yes | unchanged; none reported unresolved by the section check at this head |
| HS3.4 | AutomorphicGaloisRepresentationsPartII §§AG2.6.12, AG2.6.14 | yes | yes | `HeckeFunctor`; `localShimuraHeckeRealization` |
| HS3.4 | VStackSheavesAndLisseCategories VS2, VS4; SmoothRepresentationsOfLocalGroups SR.2; GeometricSatakeAndFusion GS3 | yes | yes | unchanged |
| HS3.5 | AutomorphicGaloisRepresentationsPartII §AG2.6.14 | yes | yes | compactness for pro-`p` level |
| HS3.5 | VStackSheavesAndLisseCategories VS4; SmoothRepresentationsOfLocalGroups SR.2, SR.6 | yes | yes | unchanged |
| HS3.8 | AutomorphicGaloisRepresentationsPartII §AG2.6.14 | yes | yes | adjoint formula |
| HS3.8 | SmoothRepresentationsOfLocalGroups §§SR.0d.1–SR.0d.2, SR.1–SR.3; VStackSheavesAndLisseCategories VS2–VS5, §VS4.0; BunGAndNewtonStrata §§3.10–3.11, 3.18 | yes | yes | unchanged; BunGAndNewtonStrata headings 3.10, 3.11, 3.18 read at this head (seeded) |
| HS3 Dependencies | AutomorphicGaloisRepresentationsPartII §AG2.6.14 | yes | yes | |
| HS3 Dependencies | the twelve other items of the line | yes | yes | unchanged; none reported unresolved by the section check at this head |
| HS4.1 | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | descended monoidal family |
| HS4.2, HS4.3, HS4.5 (prose) | AutomorphicGaloisRepresentationsPartII §AG2.6.13 | yes | yes | `excursionOperator`; `geometricSpectralAction` |
| HS4.2 | GeometricSatakeAndFusion GS3 | yes | yes | unchanged item; fusion and Verdier duality (§3.8) and finite-set functoriality (§3.5) give the dual-leg pairings |
| HS4.3 | GeometricSatakeAndFusion GS4, “Integral identification, normalization and functoriality”, and GS3 | yes | yes | unchanged items; naturality for adjoint-isomorphism maps is §4.20 of that layer; fusion in GS3 |
| HS4.3 | VStackSheavesAndLisseCategories VS2 | yes | yes | unchanged item; relative homology of solid sheaves on small v-stacks (§VS2.4) |
| HS4.5 | GeometricSatakeAndFusion GS4, “Integral identification, normalization and functoriality” | yes | yes | unchanged item; Weil restriction naturality is §4.22 of that layer |
| HS4.5 | BunGAndNewtonStrata §§2.8, 2.11–2.23 | yes | yes | unchanged item; headings 2.8, 2.11–2.14, 2.16–2.23 present at this head (no 2.15 heading in the range; seeded) |
| HS4.5 | VStackSheavesAndLisseCategories VS2 | yes | yes | unchanged item; solid sheaves and their operations (§VS2.4) |
| HS4.7 | AutomorphicGaloisRepresentationsPartII §§AG2.6.12, AG2.6.13 | yes | yes | Hecke functor; finite wild level |
| HS4 Dependencies | AutomorphicGaloisRepresentationsPartII §§AG2.6.12, AG2.6.13 | yes | yes | |
| HS4 Dependencies | GeometricSatakeAndFusion GS3–GS4; VStackSheavesAndLisseCategories VS0, VS2, VS5; BunGAndNewtonStrata Layers 0–4; RelativeFarguesFontaine Layer 7; DiamondSixOperations S2; EnhancedDerivedSheaves E5:abstract | yes | yes | unchanged |

- Change: 50 lines, each replacing `AG2.6` tokens by ids among §§AG2.6.11–AG2.6.14; no heading, layer, item, source or Lean declaration added, removed or renumbered against `b25317f` (5 layers at the merge base, 5 at the head, same ids and titles). HS2.19, HS2.20, the three new references and `core = true`, which the head has and the head of the previous review lacked, are `main`'s text and are not part of this change.
- Cross-roadmap citations resolved at this head: the rows above; §§AG2.6.11–AG2.6.14 are identical on `main` and at this head, and each cited object was located in its section.
- Seeded sample: BunGAndNewtonStrata (§§2.8, 2.11–2.23, 3.10–3.11, 3.18, Layers 0–4), VStackSheavesAndLisseCategories (VS0–VS5, §VS4.0), the integral tensor generator (HS1.0), solid-dual Demazure generation (HS1.1), AutomorphicGaloisRepresentationsPartII (§§AG2.6.11–AG2.6.14). No locator of the README is flagged as unverified, and the change touches no source locator.
- Library declarations opened: none; `Suggested.lean` (38 lines, unchanged) declares nothing, so no signature comparison or one-tactic probe applies.
- Dependency check: `depcheck: 113 roadmaps, 522 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`. The form of the supplier citations on the changed *Needs:* lines was checked separately: 0 problems.
- Elaboration of `Suggested.lean`: exit 0, no output. The worker's automatic checks all passed at this head.
- Duplication and overlaps: the change moves no ownership. No open pull request changes this roadmap, no id it cites is dropped, and it drops none. The ids of other roadmaps that two pull requests add (ReductiveGroups §3A.8, SchemeAndStackFoundations §§0.32–0.34) are not cited by this README.
- Filed text: none found.

Overlap check: read IgusaVarietiesAndTorsionConcentration, BunGAndNewtonStrata, GeometricSatakeAndFusion; `B(G,μ)` and `Bun_G`'s strata are BunGAndNewtonStrata's, local Hecke stacks, Satake and the v-sheaf local models are GeometricSatakeAndFusion's, the global Hecke functor is AutomorphicGaloisRepresentationsPartII's; all are cited here, nothing shared.

Source independence: changed passages only; the 50 changed lines alter citation ids and no prose, so 0 passages were compared with 0 sources; largest share FS, 54 of 134 bracketed citations; arrangement not compared, since no layer is added, removed or reordered.

Research link: per the README's Summary and sources, the roadmap states the Hecke action of Fargues–Scholze (Geometrization of the local Langlands correspondence, Chapter IX) on sheaves on `Bun_G`, and the towers and cohomology of local Shimura varieties of Scholze–Weinstein (Berkeley Lectures, 2020) and Pappas–Rapoport (2024, 2026); AdmissiblePairsAndPadicHodgeStructures and ShimuraVarietiesPartII consume it.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Fargues–Scholze, Astérisque (Société Mathématique de France, 2026; Crossref record 10.24033/ast.1270); Scholze–Weinstein, Berkeley Lectures on p-adic Geometry (Princeton University Press, 2020; Crossref record). No cited manuscript is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: the worker's fingerprint report could not be made at this head, so the entry for this roadmap was not checked.
- Which of the two values of the raw excursion on the `ℚ₁₁` instance is right (the question above): the two passages of FS point opposite ways.

## Source issues

- none

## For the human reviewers

- none
