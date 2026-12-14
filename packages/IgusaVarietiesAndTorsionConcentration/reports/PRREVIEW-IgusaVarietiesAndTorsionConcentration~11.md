# Review of IgusaVarietiesAndTorsionConcentration (pull request #4629 at 279a23c)

**Verdict:** accepted

**Summary.** An incremental re-review of 45 changed lines since `e08abbd`. All 45 lie in the two generated progress files (`STATUS.md`, `PROGRESS.md`), which the merge of main brought in and which are identical to main's; `README.md` and `Suggested.lean` are unchanged, and the pull request's change to this folder against main is still the same 14 README lines. The previous review had no finding, and none arises: every supplier section the 14 lines cite was resolved again at this head, where several suppliers have moved, and each still exists and states what is used. One small correction and one format note are carried, both on untouched text and neither blocking; nothing is left for a human to decide.

## C01 — Untouched text: README, lines 1269, 1273, 1277, 1812, 2303, 2358, 2359 and 2364: VectorBundlesAndIsocrystals is cited by ids `VB−1`, `VB1`–`VB4` that it does not have

A reader who looks for "VB3" in VectorBundlesAndIsocrystals finds nothing: that roadmap numbers its layers 0 to 6, at this head and on main, and no roadmap defines the `VB` ids. By the contents the contract bullet at line 2364 attaches to them, `VB−1` is Layer 0, `VB1` Layer 2, `VB2` Layer 3 (and "VB2 classification" Layer 4), `VB3` Layer 5 and `VB4` Layer 6. Lines 1288 and 1307 already cite the supplier by its layer numbers; citing by layer number everywhere would fix it, in a separate pull request.

## N01 — Untouched text: README, 3.0e (line 1334) and the GeometricSatakeAndFusion contract bullet (line 2361) attribute names to that roadmap which it does not use

`satakeCategory`, `heckeConvolution`, `fusionProduct`, `drinfeldFibreRealization` and `normalizedSatakeEquivalence` occur in no other roadmap, and `chevalleyInvolution` is a Tau Ceti Lie-algebra declaration, a different object, so a reader who searches for them finds nothing. Citing the sections of GeometricSatakeAndFusion instead, as 3.0f does with §4.25, would fix it in a separate pull request.

## Previous findings

- The previous report, of `e08abbd`, had no finding (no R01). Its C01 and N01 concern untouched lines, which this head leaves as they were; both are carried above (C01 with two further lines, 1277 and 2358, that hold the same ids).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.15–0.16, internal Hom slopes (cited by the new `PROGRESS.md` and `STATUS.md` text: Hom slopes are target minus source) | CS17 normalization (`μ_{p^∞}` has isocrystal slope −1, `ℚ_p/ℤ_p` slope 0); the three pairs | `G=ℚ_p/ℤ_p, G′=μ`: Hom slope −1−0=−1 ≤ 0, `H=μ_{p^∞}`, connected, dim 1; reversed: slope +1, `≤0` part zero, `H=0`; equal: slope 0, étale | agrees with 0.15(2) and 0.16(1)–(3) | none |
| 3.0f, imported Hecke functor (l.1351), against the suppliers at this head | `GL₂`, `μ=(1,0)`, fibre `ℙ¹`; GeometricSatakeAndFusion §4.25 at l.2167; §AG2.6.12 at l.2497 | `S_V=Λ[1](1/2)`, `S′_V=D(S_V)^∨=Λ[−1](−1/2)`, `f♮S′_V=RΓ(ℙ¹)[1](1/2)`; §4.25 still composes Satake with `A↦D(A)^∨` | agrees | none |
| 4.6, citation §L5.3 (l.1937), supplier changed since `e08abbd` | AdicCoefficientsAndComparisons l.1725; one branch, `Λ=𝔽_ℓ` | §L5.3 still states `(R^q j_*Λ)_x̄≅⋀^q(Λ(−1)^r)`: `r=1` gives `Λ`, `Λ(−1)`, 0 in degrees 0, 1, ≥2 | supports 4.6 | none |

The rows of the previous review for the other statements (3.0g–3.0i, 3.6a, 7.9a, 7.10a, the contract bullet) stand as in the previous review, of `e08abbd`: their text and the sections they cite are unchanged.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.0f | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes, l.2497 (README identical to main, unchanged since `e08abbd`) | yes | — |
| 3.0f | GeometricSatakeAndFusion §4.25 | yes, l.2167; the supplier's one changed line since `e08abbd` is l.1148 | yes: value `D(S_V)^∨` | — |
| 3.0f | VStackSheavesAndLisseCategories VS3.2–VS3.4, VS4.2–VS4.4 | yes, l.938, 982, 1034, 1157, 1198, 1235; four lines changed elsewhere (l.383–413, 1488) | yes | — |
| 3.0f | EnhancedDerivedSheaves E0–E5 | yes, layers at l.87–3021 | layer citation | supplier changed since `e08abbd`; ids kept |
| 3.0f | SmoothRepresentationsOfLocalGroups SR.6 | yes, unchanged | yes | — |
| 3.0g | AutomorphicGaloisRepresentationsPartII §AG2.6.14 | yes, l.2675 | yes | — |
| 3.0g | EndoscopicTransferAndUnitaryTraceComparison §§12.3–12.9, 12.17 | yes, unchanged | yes | — |
| 3.0g | RelativeFarguesFontaine §7.7 | yes, l.2572; changed lines since `e08abbd` are in l.2254–2698, none in the statement used | yes | — |
| 3.0g | PerfectoidSpaces P1–P3; DiamondsAndVStacks D3–D6; FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.6 | yes; R07.6 at l.8295 | layer citations | — |
| 3.0h | AutomorphicGaloisRepresentationsPartII §AG2.6.14; VStackSheavesAndLisseCategories VS4.2, VS4.4; SmoothRepresentationsOfLocalGroups SR.0d, SR.1–SR.2 | yes | yes | — |
| 3.0i | AutomorphicGaloisRepresentationsPartII §AG2.6.13; VStackSheavesAndLisseCategories VS4.2; SmoothRepresentationsOfLocalGroups SR.1, SR.4, SR.6 | yes, l.2596 | yes | — |
| 3.6a | AutomorphicGaloisRepresentationsPartII §AG2.6.14 | yes | yes | — |
| 4.6 | AdicCoefficientsAndComparisons §L5.3 | yes, l.1725 | yes (stalk formula re-read) | supplier changed since `e08abbd`; id and statement kept |
| 4.6 | ShimuraCompactifications §§7.3, 7.6 | yes, unchanged | yes | — |
| 7.9a | AutomorphicGaloisRepresentationsPartII §AG2.6.13; VStackSheavesAndLisseCategories VS4.2; ReductiveGroupsPartII RG2.5; SmoothRepresentationsOfLocalGroups SR.2–SR.6; EndoscopicTransferAndUnitaryTraceComparison §§10.3, 10.26–10.32 | yes | yes | — |
| 7.10a | AutomorphicGaloisRepresentationsPartII §AG2.6.13; VStackSheavesAndLisseCategories VS4.2–VS4.4, VS5.1 | yes, VS5.1 at l.1265 | yes | — |
| contract bullet (l.2362) | AutomorphicGaloisRepresentationsPartII §§AG2.6.12–AG2.6.14 | yes, l.2497, 2596, 2675 | yes | — |

- **Change since `e08abbd`.** 45 lines, all in `STATUS.md` and `PROGRESS.md`, generated files that arrive with the merge of main and are byte-identical to main's; the pull request does not change them. `README.md` and `Suggested.lean` are identical to `e08abbd`. Against the merge base the folder's change is 14 README lines (0 headings removed, added or retitled).
- **Generated files.** Their new text links Tau Ceti declarations on finite isocrystals' internal Hom; the module is not at the revision this branch pins (the status is keyed to a later Tau Ceti revision, as its header says), so those names were not opened. The README names none of them.
- **Source locators checked against the text: 0 new.** The change adds no locator; the README's locators are those the previous review read. No target of the seeded sample falls in a changed passage.
- **Cross-roadmap citations resolved:** the 17 rows above, at this head; six of the cited suppliers changed since `e08abbd` and every cited id and statement used is still there.
- **Library declarations opened:** none in the README's change; `Suggested.lean` declares nothing (its docstring says no headline is statable at the pins), so there is no `#check` comparison and no one-tactic probe.
- **Dependency check:** `depcheck: 24 roadmaps, 130 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- **Automatic checks, rerun:** all pass, except that the rule against changes outside the folder under review, run by hand without the list of this pull request's folders, lists 91 files of its other folders. Every file the pull request changes lies under `TauCetiRoadmap/`.
- **Elaboration:** `lake env lean` on `Suggested.lean` gives no output and exit 0.
- **The pull request's text.** The description's entry for this roadmap (no layer divided; citations now name §§AG2.6.12–AG2.6.14 and §L5.3; the dual kernel in 3.0f and the contract; §4.25) agrees with the head.

Overlap check: read HeckeStacksAndLocalShtukas, IgusaVarietiesAndTorsionConcentrationPartII and EndoscopicTransferAndUnitaryTraceComparison as in the previous review; the change since then touches no object of this roadmap, so nothing new is shared. Owners remain AutomorphicGaloisRepresentationsPartII §§AG2.6.12–AG2.6.14, GeometricSatakeAndFusion §4.25 and AdicCoefficientsAndComparisons §L5.3. The other open pull request that changes this folder (the marking of core roadmaps) merges cleanly with this one; no cited id is dropped.

Source independence: changed passages only. The change since `e08abbd` adds no roadmap prose (only generated status text, identical to main's), so 0 passages were compared with 0 sources; the previous review compared the 7 changed passages of the README with fs, sw-berkeley and kos21 and found nothing shared. Largest share csnc, as in the earlier reviews (81 of about 204 locators). No layer is added, removed or reordered, so the contents were not compared again.

Research link: Layer 7 states Koshikawa's generic vanishing (2021), which removes hypotheses of Caraiani–Scholze (2017, 2019). It is the input to Caraiani–Newton (2023) for modularity over imaginary quadratic fields and to automorphy lifting over CM fields (Allen et al., 2023). This rests on the README's summary and its sources kos21, cs17, cn23 and acc23.

## Not verifiable

- none in the changed passages.

Automatic checks set aside as false positives: the citation lead that "IntegralHeckeAndGaloisDeterminants Layer 3" (line 2001) resolves nowhere, since the line reads "Layer 3a", a layer that exists on main; and the rule that a pull request changes no file outside the roadmap folder under review, which, run by hand, lists 91 files of other folders: each folder is one of this pull request's own and has a review of its own.

## Source issues

- none

## For the human reviewers

- none
