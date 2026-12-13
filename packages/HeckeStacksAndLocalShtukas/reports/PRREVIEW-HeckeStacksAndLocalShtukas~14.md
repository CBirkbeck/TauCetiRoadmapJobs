# Review of HeckeStacksAndLocalShtukas (pull request #4629 at 1fc077c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 86 changed lines since `66d1f26`. The change re-points this README's citations of AutomorphicGaloisRepresentationsPartII from the layer AG2.6 to its sections §§AG2.6.11–AG2.6.14; the folder is the same as at the previous round, so the 43 rewritten lines were read again against those four sections, the ids of the other suppliers were confirmed at this head, and the HS4.2 Check whose line changed was recomputed. Each re-pointed citation lands on the section that states what is used, except the Downstream consumers paragraph, which names §AG2.6.12 for the spectral action stated in §AG2.6.13 (C01, not repaired since the previous round). The description's rule on single-section citations still does not describe nine citations of this folder (C02, not repaired). Accepted, with two small corrections, no format notes, one question about untouched text, and nothing left for a human to decide.

## C01 — The Downstream consumers paragraph names §AG2.6.12 as the owner of the spectral action, the excursion operators, the spectral centre and the finite wild levels, which are stated in §AG2.6.13

Raised at the previous round and unchanged at this head. A reader who follows the pointer lands on the section that constructs `HeckeModification` and `HeckeFunctor`; it has no parameter stack, no `geometricSpectralAction`, no excursion operators, no `Z_spec(G,Λ)` and no wild levels. All four are in §AG2.6.13, “The parameter stack and geometric spectral action”, where this README itself cites them in Scope and ownership (line 2466) and in the *Needs:* of HS4.7 (line 2429). The sentence is at line 2447: “owned upstream by AutomorphicGaloisRepresentationsPartII §AG2.6.12 on the Hecke functor this roadmap imports”. Before the rewrite it cited the whole layer and was correct.

Smallest repair: “owned upstream by AutomorphicGaloisRepresentationsPartII §AG2.6.13, on the Hecke functor of §AG2.6.12 that this roadmap imports”.

## C02 — The description says citations naming one section's object now name that section, but nine citations of AG2.6 in this README still cite the layer, and no entry of the description says so

Raised at the previous round. The description now reads “Citations elsewhere that name a single section's title or object now name that section, except where an entry below says otherwise; the rest stay layer citations”, and it has no entry for this roadmap. Here the rewrite reached the *Needs:* paragraphs and the prose it touched; these citations each name one section's object and still cite AG2.6:

- HS0.1 API, line 182: `HeckeModification` (§AG2.6.12).
- HS0.2 API, line 236: the bounded pieces (§AG2.6.12).
- HS1.2 API, line 597: `HeckeFunctor` (§AG2.6.12).
- HS2.9 API, line 1223: `localShimuraTower` (§AG2.6.14).
- HS4.2, line 2190: `excursionOperator` (§AG2.6.13).
- HS4.2 Check, line 2222: “AG2.6's Check”, twice (§AG2.6.13).
- HS4.3, line 2244: the geometric spectral action (§AG2.6.13).
- HS4.5, line 2306: “their geometric action is AG2.6's” (§AG2.6.13).

As layer citations they all resolve, so nothing in the README is wrong. Either add an entry to the description (“HeckeStacksAndLocalShtukas: no layer is divided; its citations of AutomorphicGaloisRepresentationsPartII Layer AG2.6 name §§AG2.6.11–AG2.6.14 in the *Needs:* paragraphs, the import paragraphs, the scope and the supplier contract; the API bullets and HS4.2–HS4.5 keep layer citations”), or convert the nine to the ids in brackets.

## Questions for the author

- Untouched text (HS4.2, the Check at line 2222, of which this change alters only the cited id). The Check says the raw composite `annihilate′_V∘(γ,1)∘create_V` of `V ↦ T_V` acts on `χ` by `2`; the Check of AutomorphicGaloisRepresentationsPartII §AG2.6.13 on the same instance (`ℚ₁₁`, `ℓ=5`, `χ(11)=2`) says the raw action gives `2⁻¹=3` and only the normalized action gives `2`. The README states the disagreement openly, and both roadmaps are on `main` with it. Which value is right? I could not decide it: the proof of FS Theorem IX.7.2 (p. 336) moves the stratum of `bμ(π^N)` to that of `b`, which for `G_m` is degree `d ↦ d+1` and supports this README; FS §IX.3 (p. 324) labels the target of `T_μ` by `B(G,μ)`, which the supplier reads as the opposite labelling. One of the two Checks should be corrected in a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| HS0.1 l.164: `Hck^I_G` is §AG2.6.12's `HeckeModification` | §AG2.6.12 against §AG2.6.11 | §AG2.6.12: groupoid `((D_i),E₁,E₂,α)`, `p₁=E₁`, `p₂=(E₂,(D_i))`, `e`, `ι_a`, `loc`; §AG2.6.11: curve and divisors only | agree |
| HS0.2 l.214: bounded pieces | `G_m`, `μ=1` | supplier: `E₂=E₁(D)`; README convention `L(−D)↪L` of type 1 gives `E₂=E₁(D)` | agree |
| HS1.2 l.584: `T_V` on `D_lis` is `HeckeFunctor` | `G_m`, `V=χ_1` | README Check `c_1(L,D)=L(−D)`: output at `L′` reads input at `L′(−D)`, degree `d↦d+1`; supplier Check `T_1`: `d↦d+1`, `a↦a−1` | agree |
| HS1.3 l.640: fusion, coalescence, monoidality | §AG2.6.12 | `T_{V⊗W}≅T_V∘T_W`, `T_{V⊠W}` for `I⊔J`, coalescence in its proof list | agree |
| HS1.4 l.691: lisse after pullback | §AG2.6.12 | “values are lisse after pullback to `BunG×Spd C`” | agree |
| HS1.5 l.711 (headline): both adjunctions | `G_m`, `χ_{±1}` | `T_1∘T_{−1}≅T_𝟙` in supplier Check; inverse equivalences are two-sided adjoints; supplier lists “the two adjunctions”, compact preservation | agree |
| HS1.7 l.763: duality | §AG2.6.12 | “duality” in its proof list | agree |
| HS1.9 l.836 (headline): coherent Weil action | `G=1`, `I={∗}` | supplier Check: descent is identity of `D(Λ)`, trivial `W_K`; HS4.1 Check: same | agree |
| HS2.9 l.1201: `localShimuraTower` | `G_m`, `μ=1` | README: nonempty iff `v_π(b)=−1`; supplier Check: `μ=+1` nonempty exactly at `b=π⁻¹`, `E_b=O(1)`; source trivial, target `E_b` on both | agree |
| HS2.10 l.1255: `E=ℚ_p` case | `GL₂`, `μ=(1,0)`, `κ(b)=−1` | supplier Check: quaternion Lubin–Tate tower, `G_b(K)` quaternion units; `O(−1/2)` gives empty tower | agree |
| HS3.4 l.1802: `localShimuraHeckeRealization` | `G_m`, `μ=±1` | `d_μ=0`, `[d](d/2)` trivial; supplier: both sides `c-Ind_U^{K^×}Λ` in degree 0 | agree |
| HS3.5 l.1838 (headline): compact for pro-`p` only | `G_m`, `b=1`, `K=ℤ_p^×`, `ℓ∣p−1` | `μ_ℓ⊂ℤ_p^×`: `H^i(μ_ℓ,𝔽_ℓ)≠0` all `i`, not compact; supplier and FS IX.3.1 (p. 324) assert compactness for pro-`p` level only | agree |
| HS3.8 l.1935: adjoint formula via `T_{W∨}` | `GL₂`, `μ=(1,0)` | `−w₀(1,0)=(0,−1)`; supplier: `T_{μ^∨}=T_{V_μ^∨}`, weight `−w₀μ`, through `i₁*T_{μ^∨}(Ri_{b*}ρ)`; FS p. 325 same shape | agree |
| HS4.1 l.2110: descended finite-set action | §AG2.6.12 | monoidal `V↦T_V` into `End(D_lis^ω)^{BW_K^I}`, coCartesian over finite sets; Check `0+1−1=0` | agree |
| HS4.2 Check l.2222: arithmetic of the instance | `ℚ₁₁`, `ℓ=5`, `χ(11)=2` | `2·3=6≡1 mod 5`, so `2⁻¹=3`; `11≡1 mod 5`, so `√11∈ℤ₅`; `(γ,1)↦2`, `(1,γ)↦3` | as stated |
| HS4.2 Check l.2222: what it quotes of the supplier | §AG2.6.13 Check | supplier: normalized `2`, raw `3`; the instance stands in §AG2.6.13, as now cited | quotation exact; the two values disagree (question) |
| HS4.2 Check l.2222: FS's `T_V` on `G_m` | FS IX.7.2 proof, p. 336, `N=1` | `A_N` on stratum `bπ^N`, `T_V(A_N)` read on stratum `b`; `E_π=O(−1)`: degree `−1↦0`, so `d↦d+1` | agrees with `HeckeFunctor` |
| HS4.7 l.2424: finite wild level | §AG2.6.13 | “a finite wild level for each object, not a uniform level”; `Λ=O_L`, `ℓ∤|π₀Z(G)|`, or characteristic 0 | agree |
| Downstream consumers l.2447 | §AG2.6.12 against §AG2.6.13 | §AG2.6.12: stacks and functor; spectral action, excursions, `Z_spec`, wild levels in §AG2.6.13 | C01 |
| Scope l.2466 | §AG2.6.13 | `geometricSpectralAction`, `excursionOperator`, `semisimpleParameter`, `Z_spec`, `Ψ_G^b`, wild level all there | agree |
| Scope l.2499: §§AG2.6.11, 12, 14 | three sections | curve and divisors (11); stacks and functor (12); tower, cohomology, realization, adjoint formula (14) | agree |
| Contracts l.2650–2654 | supplier headings | ids 11–14 carry these four titles on `main` and at the head; the two texts are identical | agree |
| Description, single-section sentence | nine `AG2.6` citations | each names one section's object; no entry for this roadmap in the description | C02 |
| HS1.0 (headline, seeded): integral tensor generator | `Ĝ=G_m`, `Q=1` | `U=χ_1⊕χ_{−1}`: `χ_k` is a summand of `U^{⊗|k|}`; `χ_1` alone reaches only `k≥0` | as stated |
| HS1.1 (seeded): solid-dual Demazure generation | exists where HS1.4 cites it | bold unit at l.535 inside HS1.1; HS1.4 *Needs:* names §HS1.1 and it | present |
| HS2.15 (headline) | `G_m`, `μ=1` | `κ(b)=−1`, `b=π⁻¹`, `E_b=O(1)`; type-1 target of `O` is `O(D)≅O(1)` | as stated |
| HS2.18 (headline): `rec_HS` | `G_m`, `μ=1`, `b=π⁻¹` | geometric Frobenius to a uniformizer, `v_11(rec_HS γ)=1` as HS4.2 uses | consistent |

Downstream use: not run (a review of a change; no statement changed).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| HS0.1 | AutomorphicGaloisRepresentationsPartII §§AG2.6.11, AG2.6.12 | yes | yes | curve and divisors; `HeckeModification` with `p₁`, `p₂`, `e`, `ι_a`, `loc` |
| HS0.1 | RelativeFarguesFontaine §§7.0–7.7, §§3.1–3.9, §§4.6–4.13 | yes | yes | items unchanged; headings present at head |
| HS0.1 | GeometricSatakeAndFusion GS0, two titled subsections | yes | yes | both titles present |
| HS0.1 | BunGAndNewtonStrata §§2.8, 2.11–2.23 | yes | yes | seeded; headings 2.8, 2.11, 2.23 present |
| HS0.2 | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | bounded pieces identified with GS0's Schubert-bounded loci |
| HS0.2 | GeometricSatakeAndFusion GS0, two titled subsections | yes | yes | unchanged |
| HS0.2 | RelativeFarguesFontaine §§7.0–7.7 | yes | yes | unchanged |
| HS0.2 | DiamondsAndVStacks D3, D4 | yes | yes | not changed by this pull request |
| HS0 Dependencies | AutomorphicGaloisRepresentationsPartII §§AG2.6.11, AG2.6.12 | yes | yes | as HS0.1 |
| HS0 Dependencies | RelativeFarguesFontaine Layers 0–4, 6–7 | yes | yes | layer headings present |
| HS0 Dependencies | BunGAndNewtonStrata Layers 0–4 | yes | yes | seeded; five layers |
| HS0 Dependencies | GeometricSatakeAndFusion GS0–GS3 | yes | yes | |
| HS0 Dependencies | DiamondsAndVStacks D3–D5 | yes | yes | |
| HS0 Dependencies | VectorBundlesAndIsocrystals Layer 5 | yes | yes | layer and title kept |
| HS0 Dependencies | DiamondSixOperations S4 | yes | yes | |
| HS1.2 | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | `HeckeFunctor`, `♮`/`!` comparison, `T_{μ,C}`, `d_μ` |
| HS1.2 | VStackSheavesAndLisseCategories VS2, VS3 | yes | yes | seeded; layers present |
| HS1.2 | GeometricSatakeAndFusion GS3 | yes | yes | |
| HS1.3 | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | fusion, coalescence, monoidal `V↦T_V` |
| HS1.3 | VStackSheavesAndLisseCategories VS2 | yes | yes | |
| HS1.3 | GeometricSatakeAndFusion GS4 “Integral identification, normalization and functoriality” | yes | yes | heading present |
| HS1.4 | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | lisse values after pullback to `BunG×Spd C` |
| HS1.4 | GeometricSatakeAndFusion GS1; GS0, two titled subsections | yes | yes | |
| HS1.4 | VStackSheavesAndLisseCategories VS2, VS3, VS4 | yes | yes | |
| HS1.4 | ReductiveGroups Layer 9 | yes | yes | Layer 9 untouched by this pull request |
| HS1.5 | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | both adjunctions; compact and ULA preservation |
| HS1.5 | EnhancedDerivedSheaves E5:presentability | yes | yes | |
| HS1.7 | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | duality |
| HS1.7 | GeometricSatakeAndFusion GS4 “Integral identification, normalization and functoriality” | yes | yes | |
| HS1.7 | VStackSheavesAndLisseCategories VS2, VS3, VS5 | yes | yes | |
| HS1.9 | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | coherent Weil actions; descent to `D_lis^{BW_K^I}` |
| HS1.9 | ClassFieldTheory §4 Layer 9 | yes | yes | |
| HS1.9 | ReductiveGroups Layer 9 | yes | yes | |
| HS1.9 | GeometricSatakeAndFusion GS4 “Integral identification, normalization and functoriality” | yes | yes | |
| HS1.9 | VStackSheavesAndLisseCategories VS1, VS2, VS4 | yes | yes | |
| HS1 Dependencies | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | as HS1.2–HS1.9 |
| HS1 Dependencies | GeometricSatakeAndFusion GS1–GS4 | yes | yes | |
| HS1 Dependencies | LanglandsParameterStacks §4.1 | yes | yes | heading 4.1 present |
| HS1 Dependencies | VStackSheavesAndLisseCategories VS0–VS5 | yes | yes | seeded |
| HS1 Dependencies | SmoothRepresentationsOfLocalGroups SR.0d–SR.3 | yes | yes | |
| HS1 Dependencies | EnhancedDerivedSheaves E5:abstract, E5:presentability | yes | yes | |
| HS1 Dependencies | ClassFieldTheory §4 Layer 9; ReductiveGroups Layer 9 | yes | yes | |
| HS2.9 | AutomorphicGaloisRepresentationsPartII §AG2.6.14 | yes | yes | `localShimuraTower`, both actions, Weil descent datum, étale period maps |
| HS2.9 | RelativeFarguesFontaine §§7.0–7.7, Layers 0–1, §§0.18–0.20, §§1.1–1.3, §§4.6–4.13 | yes | yes | headings present |
| HS2.9 | GeometricSatakeAndFusion GS0, two titled subsections | yes | yes | |
| HS2.9 | BunGAndNewtonStrata §§2.8, 2.11–2.23 | yes | yes | seeded |
| HS2.9 | DiamondsAndVStacks D5 | yes | yes | |
| HS2.9 | VectorBundlesAndIsocrystals Layer 5 “Basic section sheaves, Lubin–Tate geometry and projectivization” | yes | yes | heading kept at head |
| HS2.10 | AutomorphicGaloisRepresentationsPartII §AG2.6.14 | yes | yes | tower, transitions, actions, period map |
| HS2.10 | EndoscopicTransferAndUnitaryTraceComparison §12.17 | yes | yes | |
| HS2.10 | GeometricSatakeAndFusion GS0 “Open cells, action truncation and minuscule flags” | yes | yes | |
| HS2.10 | DiamondsAndVStacks D6; AdicEtaleGeometry A2; AdicSpacesPartII R0 | yes | yes | |
| HS2 Dependencies | AutomorphicGaloisRepresentationsPartII §AG2.6.14 | yes | yes | |
| HS2 Dependencies | RelativeFarguesFontaine Layers 0–4, 6–7; BunGAndNewtonStrata Layers 0–4 | yes | yes | |
| HS2 Dependencies | VectorBundlesAndIsocrystals Layers 0, 5, 6 | yes | yes | Layers 0 and 6 now sectioned; ids and titles kept |
| HS2 Dependencies | GeometricSatakeAndFusion GS0; DiamondsAndVStacks D3–D6 | yes | yes | |
| HS2 Dependencies | AdicEtaleGeometry A2; AdicSpacesPartII R0; ReductiveGroupsPartII RG2.0 | yes | yes | |
| HS2 Dependencies | PadicHodgeTheory §§0.1, 3.2–3.5 | yes | yes | |
| HS2 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.4.13 | yes | yes | |
| HS2 Dependencies | DiamondSixOperations S0; ClassFieldTheory §4 Layer 9 | yes | yes | |
| HS3.4 | AutomorphicGaloisRepresentationsPartII §§AG2.6.12, AG2.6.14 | yes | yes | `HeckeFunctor`; `localShimuraHeckeRealization`, shift fixed by `d_μ` |
| HS3.4 | VStackSheavesAndLisseCategories VS2, VS4 | yes | yes | |
| HS3.4 | SmoothRepresentationsOfLocalGroups SR.2; GeometricSatakeAndFusion GS3 | yes | yes | |
| HS3.5 | AutomorphicGaloisRepresentationsPartII §AG2.6.14 | yes | yes | smooth `G_b(K)`-complex, compact for pro-`p` `U`, continuous `W_E` |
| HS3.5 | VStackSheavesAndLisseCategories VS4 | yes | yes | |
| HS3.5 | SmoothRepresentationsOfLocalGroups SR.2, SR.6 | yes | yes | |
| HS3.8 | AutomorphicGaloisRepresentationsPartII §AG2.6.14 | yes | yes | adjoint formula via `i₁*T_{μ^∨}(Ri_{b*}ρ)`; finite length over `ℚ̄_ℓ` |
| HS3.8 | SmoothRepresentationsOfLocalGroups §§SR.0d.1–SR.0d.2, SR.1, SR.2, SR.3 | yes | yes | |
| HS3.8 | VStackSheavesAndLisseCategories VS2, VS3, VS4, §VS4.0, VS5 | yes | yes | seeded; VS4.0 heading present |
| HS3.8 | BunGAndNewtonStrata §§3.10–3.11, 3.18 | yes | yes | seeded; three headings present |
| HS3 Dependencies | VStackSheavesAndLisseCategories VS2–VS5 | yes | yes | |
| HS3 Dependencies | SmoothRepresentationsOfLocalGroups SR.0d–SR.3, SR.6 | yes | yes | |
| HS3 Dependencies | ClassicalAdicEtaleCohomology §§8.1–8.6, 9.4–9.7 | yes | yes | |
| HS3 Dependencies | DiamondSixOperations S0–S5 | yes | yes | |
| HS3 Dependencies | AdicCoefficientsAndComparisons L0 | yes | yes | L0 now §§L0.1–L0.6; layer id and title kept |
| HS3 Dependencies | EnhancedDerivedSheaves E5:abstract; GeometricSatakeAndFusion GS3–GS4 | yes | yes | |
| HS3 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1–R07.2; AInfCohomology AI.2 | yes | yes | |
| HS3 Dependencies | EndoscopicTransferAndUnitaryTraceComparison §§12.3–12.8, 12.17 | yes | yes | |
| HS3 Dependencies | IgusaVarietiesAndTorsionConcentration §0.11, §0.27 | yes | yes | headings 0.11, 0.27 present |
| HS3 Dependencies | AutomorphicGaloisRepresentationsPartII §AG2.6.14 | yes | yes | |
| HS4.1 | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | descended monoidal family, coCartesian in `I` |
| HS4.2 | GeometricSatakeAndFusion GS3 | yes | yes | “Layer GS3: Fusion and symmetric tensor structure”: §3.8 gives the internal dual `sw*D(A)` with evaluation and coevaluation, §3.5 the finite-set functoriality; citation unchanged by this pull request |
| HS4.7 | AutomorphicGaloisRepresentationsPartII §§AG2.6.12, AG2.6.13 | yes | yes | Hecke functor; finite wild level of each compact object |
| HS4 Dependencies | AutomorphicGaloisRepresentationsPartII §§AG2.6.12, AG2.6.13 | yes | yes | |
| HS4 Dependencies | GeometricSatakeAndFusion GS3–GS4; VStackSheavesAndLisseCategories VS0, VS2, VS5 | yes | yes | |
| HS4 Dependencies | BunGAndNewtonStrata Layers 0–4; RelativeFarguesFontaine Layer 7 | yes | yes | |
| HS4 Dependencies | DiamondSixOperations S2; EnhancedDerivedSheaves E5:abstract | yes | yes | |

- Change: 43 lines, each replacing `AG2.6` tokens by ids among §§AG2.6.11–AG2.6.14; no heading, layer, item or Lean declaration added, removed or renumbered against `66d1f26`. The folder is identical to the head the previous round read.
- Previous round: no findings; C01 and C02 are not repaired and are repeated above.
- Cross-roadmap citations resolved at this head: the rows above. §§AG2.6.11–AG2.6.14 were read in full and are identical on `main` and at this head; for the other suppliers the cited headings were confirmed present, the content of those untouched items not being re-read.
- Seeded sample: BunGAndNewtonStrata §§2.8, 2.11–2.23, 3.10–3.11, 3.18 and Layers 0–4; VStackSheavesAndLisseCategories VS0–VS5 and §VS4.0; the integral tensor generator (HS1.0) and solid-dual Demazure generation (HS1.1); AutomorphicGaloisRepresentationsPartII §§AG2.6.11–AG2.6.14.
- Source locators read: 3 (FS Theorem IX.3.1 and its proof, pp. 324–325; the adjoint formula after it, p. 325; the proof of Theorem IX.7.2, p. 336).
- Library declarations opened: none; the change touches no Lean name and `Suggested.lean` declares nothing, so no signature or one-tactic probe applies.
- Automatic checks: all passed on rerun except the count of changes outside the folder (set aside below). Dependency check output: `depcheck: 29 roadmaps, 138 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration of `Suggested.lean`: exit 0, no output.

Duplication and overlaps. The change moves no ownership: the Hecke stacks, `HeckeFunctor`, the spectral action and the minuscule towers stay AutomorphicGaloisRepresentationsPartII's and are cited. No id this README cites is dropped by an open pull request, and this pull request drops none of its ids. Two other open pull requests change this README; one merges cleanly with this head and the other conflicts only in other folders; the description's shared-folder list names both for this folder.

Overlap check: read IgusaVarietiesAndTorsionConcentration, BunGAndNewtonStrata, GeometricSatakeAndFusion, VStackSheavesAndLisseCategories; `Bun_G` and its strata are VStackSheavesAndLisseCategories' (§VS4.0), `B(G,μ)` is BunGAndNewtonStrata's, local Hecke stacks and Satake are GeometricSatakeAndFusion's, the global Hecke functor is AutomorphicGaloisRepresentationsPartII's; all are cited here, nothing shared.

Source independence: changed passages only; 4 changed passages with mathematical prose (HS1.4 l.691, HS4.2 l.2222, HS4.7 l.2424, Downstream consumers l.2447) compared with 1 source (FS at IX.3.1 and IX.7.2), none shared beyond the standard name “standard modification” and formulas; largest share FS, 54 of 124 bracketed citations; arrangement not compared, since no layer is added, removed or reordered.

Research link: per the README's Summary and sources, the roadmap states the Hecke action of Fargues–Scholze (2021, Chapter IX) on solid and lisse sheaves on `Bun_G` and the towers and cohomology of local Shimura varieties (Scholze–Weinstein, Berkeley Lectures, Lectures 23–24); AdmissiblePairsAndPadicHodgeStructures consumes its period-domain results.

## Not verifiable

- Which of the two values of the raw excursion on the `ℚ₁₁` instance is right (see the question): FS's two passages point opposite ways and the definition of the bound in FS Chapter VI was not traced through.

Automatic checks set aside as false positives: the count of changes outside this roadmap's folder (86), which guards against edits to other roadmaps: they are the other roadmap folders this pull request revises, each with a review of its own. The citation resolver's lead `dim.trg` is Scholze's dimension notation in untouched text of HS0.3, not a Lean name.

## Source issues

- none

## For the human reviewers

- none
