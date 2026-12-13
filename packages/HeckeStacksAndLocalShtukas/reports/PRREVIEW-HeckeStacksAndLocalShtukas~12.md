# Review of HeckeStacksAndLocalShtukas (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 86 changed lines since `66d1f26`. The change re-points the README's citations of AutomorphicGaloisRepresentationsPartII from the layer AG2.6 to its sections §§AG2.6.11–AG2.6.14. All 43 rewritten lines were checked against those sections on `main`, the cited ids of the other suppliers this pull request also edits were checked at its head, and the HS4.2 Check whose line changed was recomputed. Each re-pointed citation lands on the section that states what it is used for, with one exception: the Downstream consumers paragraph now names §AG2.6.12 as the owner of the spectral action, which is stated in §AG2.6.13 (C01). The description's sentence on citations that name one section's object does not hold for nine citations in this folder (C02). The verdict is accepted, with two small corrections, no format notes and nothing blocking, and nothing is left for a human to decide.

## C01 — The Downstream consumers paragraph names §AG2.6.12 as the owner of the spectral action, the excursion operators, the spectral centre and the finite wild levels, but those are stated in §AG2.6.13

A reader who follows the pointer lands on the section that constructs the Hecke stacks and `HeckeFunctor`. That section has no parameter stack, no `geometricSpectralAction`, no excursion operators, no `Z_spec(G,Λ)` and no wild levels. All four are in §AG2.6.13 ("The parameter stack and geometric spectral action"), and this README already cites them there in Scope and ownership (line 2466) and in the *Needs:* of HS4.7 (line 2429). The faulty sentence is at line 2447: "owned upstream by AutomorphicGaloisRepresentationsPartII §AG2.6.12 on the Hecke functor this roadmap imports". Before the rewrite it cited the whole layer, so it was correct.

Smallest repair: "owned upstream by AutomorphicGaloisRepresentationsPartII §AG2.6.13, on the Hecke functor of §AG2.6.12 that this roadmap imports".

## C02 — The description says that citations naming one section's object now name that section, but nine citations of AG2.6 in this README still cite the layer

The description says: "Citations elsewhere that name a single section's title or object now name that section; the rest stay layer citations". In this folder the rewrite stopped at the *Needs:* paragraphs and the prose paragraphs. The following citations each name an object of a single section and still cite AG2.6:

- HS0.1 API, line 182: `HeckeModification` (§AG2.6.12).
- HS0.2 API, line 236: the bounded pieces (§AG2.6.12).
- HS1.2 API, line 597: `HeckeFunctor` (§AG2.6.12).
- HS2.9 API, line 1223: `localShimuraTower` (§AG2.6.14).
- HS4.2, line 2190: `excursionOperator` (§AG2.6.13).
- HS4.2 Check, line 2222: "AG2.6's Check", twice (§AG2.6.13).
- HS4.3, line 2244: the geometric spectral action (§AG2.6.13).
- HS4.5, line 2306: "their geometric action is AG2.6's" (§AG2.6.13).

As layer citations they all still resolve, so nothing in the README is wrong. The fix is to the description. Either narrow the sentence (for example, "in the *Needs:* paragraphs and in the prose the rewrite touched"), or, if the author prefers, convert those nine citations to the ids given in brackets.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| HS0.1 l.164: `Hck^I_G` is §AG2.6.12's `HeckeModification` | AG2.6.12 vs AG2.6.11 text | AG2.6.12 builds it over `BunG×(Div¹_K)^I` with `p₁=E₁`, `p₂=(E₂,(D_i))`, `e`, `ι_a`, `loc`; AG2.6.11 has curve and divisors only | agree |
| HS0.2 l.214: bounded pieces are §AG2.6.12's | `G_m`, `μ=1` | AG2.6.12: bounded piece `E₂=E₁(D)`; HS conventions: `L(−D)↪L` has type 1, so `E₂=E₁(D)` | agree |
| HS1.2 l.584: `T_V` on `D_lis` is `HeckeFunctor` | `G_m`, `V=χ_1` | HS1.2 Check `c_1(L,D)=L(−D)`: degree `d↦d+1`, `κ` `a↦a−1`; AG2.6.12 Check: `T_1` `d↦d+1`, `a↦a−1` | agree |
| HS1.3 l.640: fusion, coalescence, monoidality | AG2.6.12 | `T_{V⊗W}≅T_V∘T_W`, `T_{V⊠W}` for `I⊔J`, coalescence among its proof targets | agree |
| HS1.4 l.691: lisseness after pullback | AG2.6.12 | "values are lisse after pullback to `BunG×Spd C`" | agree |
| HS1.5 l.712 (headline): both adjunctions | `G_m`, `χ_{±1}` | pullbacks along `L↦L(∓D)` are mutually inverse, so `T_{χ_{−1}}` is left and right adjoint to `T_{χ_1}`; AG2.6.12 lists both adjunctions | agree |
| HS1.7 l.763: duality | AG2.6.12 | "duality" among its proof targets | agree |
| HS1.9 l.836 (headline): coherent Weil action | `G=1`, `I={∗}` | AG2.6.12 Check: descent is identity of `D(Λ)` with trivial `W_K`-action; HS4.1 Check: same | agree |
| HS2.9 l.1201: `localShimuraTower` | `G_m`, `μ=1` | HS2.9: nonempty iff `v_π(b)=−1`; AG2.6.14 Check: `μ=+1` nonempty exactly at `b=π⁻¹` | agree |
| HS2.10 l.1255: `E=ℚ_p` case | `GL₂`, `μ=(1,0)`, basic `κ(b)=−1` | AG2.6.14 Check: quaternion Lubin–Tate tower, `G_b(K)=D^×` | agree |
| HS3.4 l.1802: `localShimuraHeckeRealization` | `G_m`, `μ=±1` | `d_μ=0`, `[d](d/2)` trivial; AG2.6.14: both sides `c-Ind_U^{K^×}Λ` in degree 0 | agree |
| HS3.5 l.1838 (headline): compactness only for pro-`p` | `G_m`, `μ=0`, `b=1`, `K=O_E^×`, `𝔽_ℓ`, `ℓ∣q−1` | `μ_ℓ⊂O_E^×` gives `H^i(μ_ℓ,𝔽_ℓ)≠0` for all `i`: not compact; AG2.6.14 asserts compactness for pro-`p` `U` only | agree |
| HS3.8 l.1935: adjoint formula via `T_{μ^∨}` | `GL₂`, `μ=(1,0)` | `−w₀(1,0)=(0,−1)`; AG2.6.14: `T_{μ^∨}=T_{V_μ^∨}`, highest weight `−w₀μ` | agree |
| HS4.1 l.2110: descended finite-set action | AG2.6.12 | `V↦T_V` monoidal into `End(D_lis^ω)^{BW_K^I}`, coCartesian over finite sets | agree |
| HS4.2 Check l.2222: instance values | `E=ℚ₁₁`, `ℓ=5`, `χ(11)=2`, `γ` geometric Frobenius | `(γ,1)`: `χ(rec_HS γ)=2`; `(1,γ)`: `2⁻¹=3` in `𝔽₅` (`2·3=6≡1`); `√11∈ℤ₅` since `11≡1 mod 5` | as stated |
| HS4.2 Check l.2222: quotation of the supplier | AG2.6.13 Check | normalized action `2`, raw action from `V↦T_V` `2⁻¹=3`; instance now cited at §AG2.6.13, where it stands | as stated |
| HS4.2 Check l.2222: FS's `T_{V_μ}` | FS IX.7.2 proof p. 336, `G_m`, `N=1` | `E_{bπ}=E_b(−1)` (FS II.2: `O(n)↔π^{−n}σ`): degree `d−1↦d`, i.e. `d↦d+1`; AG2.6.12 `T_1`: `d↦d+1` | agree |
| HS4.7 l.2424: finite wild level | AG2.6.13 | "finite wild level for each object", `Λ=O_L` with `ℓ∤|π₀Z(G)|` or characteristic 0 | agree |
| Downstream consumers l.2447 | AG2.6.12 vs AG2.6.13 | AG2.6.12: Hecke stacks and functor only; spectral action, excursions, `Z_spec`, wild levels: AG2.6.13 | C01 |
| Scope l.2466: spectral data owned by §AG2.6.13 | AG2.6.13 | `geometricSpectralAction`, `excursionOperator`, `semisimpleParameter`, `Z_spec`, `Ψ_G^b`, finite wild level all there | agree |
| Scope l.2499: §§AG2.6.11, 12, 14 | three sections | curve/divisors (11); Hecke stacks/functor (12); tower, cohomology, realization, adjoint formula (14) | agree |
| Contracts l.2650–2654: four ids with titles | supplier headings | ids 11–14 carry exactly these four titles on `main` and at the head | agree |
| Description sentence on single-section citations | nine remaining `AG2.6` citations | valid layer citations; each names one section's object (lines 182 … 2306) | C02 |
| HS1.0 (headline): integral tensor generator | `Ĝ=G_m`, `Q=1`, `U=χ_1⊕χ_{−1}` | `χ_k` a summand of `U^{⊗|k|}`; `χ_1` alone gives only `k≥0` | as stated |
| HS2.15 (headline): nonempty iff `[b]∈B(G,μ⁻¹)` | `G_m`, `μ=1` | `κ(b)=−1`, `b=π⁻¹`, `E_b=O(1)`; type-1 from `O` gives `E₂=O(D)≅O(1)` | as stated |
| HS2.18 (headline): `rec_HS` | `G_m`, `μ=id`, `b=π⁻¹` | infinite level `ℤ×Spd Ĕ_∞`; geometric Frobenius to uniformizer, as Conventions fix | as stated |
| HS3.8 (headline): `X(ρ)` | trivial weight, `b=1` | `X(ρ)=ρ`, level-`K` maps are `ρ^K`, as the README's Check says | as stated |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| HS0.1 | AutomorphicGaloisRepresentationsPartII §§AG2.6.11, AG2.6.12 | yes | yes | relative curve and divisors; `HeckeModification` with `p₁`, `p₂`, `e`, `ι_a`, `loc` |
| HS0.1 | RelativeFarguesFontaine §§7.0–7.7 | yes | yes | item unchanged; ids unchanged at head |
| HS0.1 | GeometricSatakeAndFusion GS0, two titled subsections | yes | yes | both headings at head |
| HS0.1 | RelativeFarguesFontaine §§3.1–3.9 | yes | yes | item unchanged |
| HS0.1 | RelativeFarguesFontaine §§4.6–4.13 | yes | yes | item unchanged |
| HS0.1 | BunGAndNewtonStrata §§2.8, 2.11–2.23 | yes | yes | seeded; headings unchanged at head |
| HS0.2 | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | bounded pieces equal to GS0's Schubert-bounded loci |
| HS0.2 | GeometricSatakeAndFusion GS0, two titled subsections | yes | yes | item unchanged |
| HS0.2 | RelativeFarguesFontaine §§7.0–7.7 | yes | yes | item unchanged |
| HS0.2 | DiamondsAndVStacks D3 | yes | yes | not changed by this pull request |
| HS0.2 | DiamondsAndVStacks D4 | yes | yes | not changed by this pull request |
| HS0 Dependencies | AutomorphicGaloisRepresentationsPartII §§AG2.6.11, AG2.6.12 | yes | yes | as HS0.1 |
| HS0 Dependencies | RelativeFarguesFontaine Layers 0–4, 6–7 | yes | yes | layer headings unchanged |
| HS0 Dependencies | BunGAndNewtonStrata Layers 0–4 | yes | yes | seeded |
| HS0 Dependencies | GeometricSatakeAndFusion GS0–GS3 | yes | yes | layer headings unchanged |
| HS0 Dependencies | DiamondsAndVStacks D3–D5 | yes | yes | |
| HS0 Dependencies | VectorBundlesAndIsocrystals Layer 5 | yes | yes | Layer 5 not resectioned |
| HS0 Dependencies | DiamondSixOperations S4 | yes | yes | |
| HS1.2 | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | `HeckeFunctor`, `♮`/`!` comparison, `T_{μ,C}`, `d_μ` |
| HS1.2 | VStackSheavesAndLisseCategories VS2 | yes | yes | item unchanged |
| HS1.2 | VStackSheavesAndLisseCategories VS3 | yes | yes | item unchanged |
| HS1.2 | GeometricSatakeAndFusion GS3 | yes | yes | item unchanged |
| HS1.3 | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | fusion, coalescence, monoidal `V↦T_V` |
| HS1.3 | VStackSheavesAndLisseCategories VS2 | yes | yes | |
| HS1.3 | GeometricSatakeAndFusion GS4 “Integral identification, normalization and functoriality” | yes | yes | layer heading at head |
| HS1.4 | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | lisse values after pullback to `BunG×Spd C` |
| HS1.4 | GeometricSatakeAndFusion GS1 | yes | yes | |
| HS1.4 | VStackSheavesAndLisseCategories VS3 | yes | yes | |
| HS1.4 | ReductiveGroups Layer 9 | yes | yes | only Layer 5 resectioned by this pull request |
| HS1.4 | VStackSheavesAndLisseCategories VS2 | yes | yes | |
| HS1.4 | VStackSheavesAndLisseCategories VS4 | yes | yes | |
| HS1.4 | GeometricSatakeAndFusion GS0, two titled subsections | yes | yes | |
| HS1.5 | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | both adjunctions; compact and ULA preservation |
| HS1.5 | EnhancedDerivedSheaves E5:presentability | yes | yes | layer heading unchanged |
| HS1.7 | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | duality |
| HS1.7 | GeometricSatakeAndFusion GS4 “Integral identification, normalization and functoriality” | yes | yes | |
| HS1.7 | VStackSheavesAndLisseCategories VS2 | yes | yes | |
| HS1.7 | VStackSheavesAndLisseCategories VS3 | yes | yes | |
| HS1.7 | VStackSheavesAndLisseCategories VS5 | yes | yes | |
| HS1.9 | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | coherent Weil actions; descent to `D_lis^{BW_K^I}` |
| HS1.9 | ClassFieldTheory §4 Layer 9 | yes | yes | “the local Weil group” |
| HS1.9 | ReductiveGroups Layer 9 | yes | yes | |
| HS1.9 | GeometricSatakeAndFusion GS4 “Integral identification, normalization and functoriality” | yes | yes | |
| HS1.9 | VStackSheavesAndLisseCategories VS1 | yes | yes | |
| HS1.9 | VStackSheavesAndLisseCategories VS2 | yes | yes | |
| HS1.9 | VStackSheavesAndLisseCategories VS4 | yes | yes | |
| HS1 Dependencies | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | as HS1.2–HS1.9 |
| HS1 Dependencies | GeometricSatakeAndFusion GS1–GS4 | yes | yes | |
| HS1 Dependencies | LanglandsParameterStacks §4.1 | yes | yes | not changed by this pull request |
| HS1 Dependencies | VStackSheavesAndLisseCategories VS0–VS5 | yes | yes | seeded |
| HS1 Dependencies | SmoothRepresentationsOfLocalGroups SR.0d–SR.3 | yes | yes | |
| HS1 Dependencies | EnhancedDerivedSheaves E5:abstract, E5:presentability | yes | yes | |
| HS1 Dependencies | ClassFieldTheory §4 Layer 9 | yes | yes | |
| HS1 Dependencies | ReductiveGroups Layer 9 | yes | yes | |
| HS2.9 | AutomorphicGaloisRepresentationsPartII §AG2.6.14 | yes | yes | `localShimuraTower`, both actions, Weil descent datum, étale period maps |
| HS2.9 | RelativeFarguesFontaine §§7.0–7.7 | yes | yes | |
| HS2.9 | RelativeFarguesFontaine Layers 0–1 | yes | yes | |
| HS2.9 | RelativeFarguesFontaine §§0.18–0.20 | yes | yes | |
| HS2.9 | RelativeFarguesFontaine §§1.1–1.3 | yes | yes | |
| HS2.9 | RelativeFarguesFontaine §§4.6–4.13 | yes | yes | |
| HS2.9 | GeometricSatakeAndFusion GS0, two titled subsections | yes | yes | |
| HS2.9 | BunGAndNewtonStrata §§2.8, 2.11–2.23 | yes | yes | seeded |
| HS2.9 | DiamondsAndVStacks D5 | yes | yes | |
| HS2.9 | VectorBundlesAndIsocrystals Layer 5 “Basic section sheaves, Lubin–Tate geometry and projectivization” | yes | yes | heading kept at head |
| HS2.10 | AutomorphicGaloisRepresentationsPartII §AG2.6.14 | yes | yes | tower, transitions, actions, period map |
| HS2.10 | EndoscopicTransferAndUnitaryTraceComparison §12.17 | yes | yes | not changed by this pull request |
| HS2.10 | GeometricSatakeAndFusion GS0 “Open cells, action truncation and minuscule flags” | yes | yes | heading kept |
| HS2.10 | DiamondsAndVStacks D6 | yes | yes | |
| HS2.10 | AdicEtaleGeometry A2 | yes | yes | |
| HS2.10 | AdicSpacesPartII R0 | yes | yes | |
| HS2 Dependencies | AutomorphicGaloisRepresentationsPartII §AG2.6.14 | yes | yes | |
| HS2 Dependencies | RelativeFarguesFontaine Layers 0–4, 6–7 | yes | yes | |
| HS2 Dependencies | BunGAndNewtonStrata Layers 0–4 | yes | yes | |
| HS2 Dependencies | VectorBundlesAndIsocrystals Layers 0, 5, 6 | yes | yes | Layers 0, 6 now numbered; layers and titles kept |
| HS2 Dependencies | GeometricSatakeAndFusion GS0 | yes | yes | |
| HS2 Dependencies | DiamondsAndVStacks D3–D6 | yes | yes | |
| HS2 Dependencies | AdicEtaleGeometry A2 | yes | yes | |
| HS2 Dependencies | AdicSpacesPartII R0 | yes | yes | |
| HS2 Dependencies | ReductiveGroupsPartII RG2.0 | yes | yes | |
| HS2 Dependencies | PadicHodgeTheory §§0.1, 3.2–3.5 | yes | yes | |
| HS2 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.4.13 | yes | yes | |
| HS2 Dependencies | DiamondSixOperations S0 | yes | yes | |
| HS2 Dependencies | ClassFieldTheory §4 Layer 9 | yes | yes | |
| HS3.4 | AutomorphicGaloisRepresentationsPartII §§AG2.6.12, AG2.6.14 | yes | yes | `HeckeFunctor`; `localShimuraHeckeRealization` with shift `d_μ` |
| HS3.4 | VStackSheavesAndLisseCategories VS4 | yes | yes | |
| HS3.4 | SmoothRepresentationsOfLocalGroups SR.2 | yes | yes | |
| HS3.4 | GeometricSatakeAndFusion GS3 | yes | yes | |
| HS3.4 | VStackSheavesAndLisseCategories VS2 | yes | yes | |
| HS3.5 | AutomorphicGaloisRepresentationsPartII §AG2.6.14 | yes | yes | smooth `G_b(K)`-complex, compact for pro-`p` `U`, continuous `W_E` |
| HS3.5 | VStackSheavesAndLisseCategories VS4 | yes | yes | |
| HS3.5 | SmoothRepresentationsOfLocalGroups SR.2 | yes | yes | |
| HS3.5 | SmoothRepresentationsOfLocalGroups SR.6 | yes | yes | |
| HS3.8 | AutomorphicGaloisRepresentationsPartII §AG2.6.14 | yes | yes | adjoint formula via `i₁*T_{μ^∨}(Ri_{b*}ρ)`; finite length over `ℚ̄_ℓ` |
| HS3.8 | SmoothRepresentationsOfLocalGroups §§SR.0d.1–SR.0d.2 | yes | yes | |
| HS3.8 | SmoothRepresentationsOfLocalGroups SR.1 | yes | yes | |
| HS3.8 | SmoothRepresentationsOfLocalGroups SR.2 | yes | yes | |
| HS3.8 | SmoothRepresentationsOfLocalGroups SR.3 | yes | yes | |
| HS3.8 | VStackSheavesAndLisseCategories VS4 | yes | yes | |
| HS3.8 | VStackSheavesAndLisseCategories §VS4.0 | yes | yes | seeded; heading kept |
| HS3.8 | BunGAndNewtonStrata §§3.10–3.11, 3.18 | yes | yes | seeded |
| HS3.8 | VStackSheavesAndLisseCategories VS5 | yes | yes | |
| HS3.8 | VStackSheavesAndLisseCategories VS3 | yes | yes | |
| HS3.8 | VStackSheavesAndLisseCategories VS2 | yes | yes | |
| HS3 Dependencies | VStackSheavesAndLisseCategories VS2–VS5 | yes | yes | |
| HS3 Dependencies | SmoothRepresentationsOfLocalGroups SR.0d–SR.3, SR.6 | yes | yes | |
| HS3 Dependencies | ClassicalAdicEtaleCohomology §§8.1–8.6, 9.4–9.7 | yes | yes | |
| HS3 Dependencies | DiamondSixOperations S0–S5 | yes | yes | |
| HS3 Dependencies | AdicCoefficientsAndComparisons L0 | yes | yes | L0 now §§L0.1–L0.6; layer kept |
| HS3 Dependencies | EnhancedDerivedSheaves E5:abstract | yes | yes | |
| HS3 Dependencies | GeometricSatakeAndFusion GS3–GS4 | yes | yes | |
| HS3 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1–R07.2 | yes | yes | |
| HS3 Dependencies | AInfCohomology AI.2 | yes | yes | |
| HS3 Dependencies | EndoscopicTransferAndUnitaryTraceComparison §§12.3–12.8, 12.17 | yes | yes | |
| HS3 Dependencies | IgusaVarietiesAndTorsionConcentration §0.11, §0.27 | yes | yes | headings kept |
| HS3 Dependencies | AutomorphicGaloisRepresentationsPartII §AG2.6.14 | yes | yes | |
| HS4.1 | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | descended monoidal family, coCartesian in `I` |
| HS4.2 | GeometricSatakeAndFusion GS3 | yes | yes | §3.4 symmetric monoidal fusion; §3.8 internal dual `sw*D(A)` keeping evaluation and coevaluation, as creation and annihilation use; GS3 untouched by this pull request |
| HS4.7 | AutomorphicGaloisRepresentationsPartII §§AG2.6.12, AG2.6.13 | yes | yes | Hecke functor; finite wild level of each compact object |
| HS4 Dependencies | AutomorphicGaloisRepresentationsPartII §§AG2.6.12, AG2.6.13 | yes | yes | |
| HS4 Dependencies | GeometricSatakeAndFusion GS3–GS4 | yes | yes | |
| HS4 Dependencies | VStackSheavesAndLisseCategories VS0, VS2, VS5 | yes | yes | |
| HS4 Dependencies | BunGAndNewtonStrata Layers 0–4 | yes | yes | |
| HS4 Dependencies | RelativeFarguesFontaine Layer 7 | yes | yes | |
| HS4 Dependencies | DiamondSixOperations S2 | yes | yes | |
| HS4 Dependencies | EnhancedDerivedSheaves E5:abstract | yes | yes | |

- Change: 43 lines. The word-level diff replaces only `AG2.6` tokens with ids among §§AG2.6.11–AG2.6.14. No heading, layer, item or Lean declaration is added, removed or renumbered against `66d1f26`.
- Previous review (round 11): no finding, correction or format note. Its deferred point concerns HS2.19 of another pull request, which is not in this head.
- Cross-roadmap citations resolved at this head: 125 rows above.
  - AutomorphicGaloisRepresentationsPartII §§AG2.6.11–AG2.6.14: identical on `main` and at this head.
  - Other items: content settled by earlier reviews. This round confirmed that each id exists and keeps its subject: heading diffs against `main` for the 11 suppliers this pull request edits. VectorBundlesAndIsocrystals Layers 0 and 6 and AdicCoefficientsAndComparisons L0 are now numbered, with their titles kept.
- Seeded sample:
  - The integral tensor generator (HS1.0) and solid-dual Demazure generation (HS1.1) exist where HS4.7 and HS1.4 cite them.
  - BunGAndNewtonStrata §§2.8, 2.11–2.23, 3.10–3.11, 3.18 and VStackSheavesAndLisseCategories VS0–VS5, §VS4.0, §VS3.2 are present at this head.
- Source locators read: 6 (FS VII.4.3 p. 263; IX.2.1 and its proof p. 322; IX.5.1 proof p. 328; IX.7.2 proof p. 336; the II.2 slope convention; the printed-page offset stated in the references).
- Library declarations opened: none. The change touches no Lean name, and `Suggested.lean` declares nothing.
- Automatic checks: the worker's checks all passed. The rerun gives every counter 0 except changes outside the folder (86, set aside). Dependency check: 35 roadmaps, 163 edges, 0 problems; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` exits 0 with no output, so no probe applies. The downstream-use check was not run: this is a review of a change, and no statement changed.

Duplication and overlaps. The change moves no ownership: the Hecke stacks, `HeckeFunctor`, the spectral action and the minuscule towers stay AutomorphicGaloisRepresentationsPartII's and are cited, not restated. No id this README cites is dropped by an open pull request. #4856, which also changes this README, touches lines next to but not on the rewritten ones (HS2.19–HS2.20, HS2 Dependencies, Downstream consumers, Scope), and the description's merge-order block lists it for this folder.

Overlap check: read IgusaVarietiesAndTorsionConcentration, BunGAndNewtonStrata, GeometricSatakeAndFusion, VStackSheavesAndLisseCategories. IgusaVarietiesAndTorsionConcentration cites §AG2.6.12 for the same Hecke functor and owns only adapters. `Bun_G` and its strata are VStackSheavesAndLisseCategories' (§VS4.0). `B(G,μ)` and the arithmetic refinements are BunGAndNewtonStrata's. Local Hecke stacks and Satake are GeometricSatakeAndFusion's. All are cited here, not restated, and nothing is shared.

Source independence: changed passages only. 4 changed passages carrying mathematical prose (HS1.4 l.691, HS4.2 l.2222, HS4.7 l.2424, Downstream consumers l.2447) were compared with 1 source (FS at IX.2.1, IX.5.1 and IX.7.2), and nothing is shared beyond the standard name "standard modification" and formulas. The other changed lines are citation ids. Largest share of the README's bracketed source citations: FS, 54 of 124. The arrangement was not compared, because no layer was added, removed or reordered.

Research link: per the README's Summary and sources, the roadmap states the Hecke action of Fargues–Scholze (2021, Chapter IX) on solid and lisse sheaves on `Bun_G`, and the towers and cohomology of local Shimura varieties (Scholze–Weinstein, Berkeley Lectures, Lectures 23–24). Their finiteness and duality use Dat–Helm–Kurinczuk–Moss (2022), Hamann–Hansen–Scholze (2024) and Hamann–Imai (2025). AdmissiblePairsAndPadicHodgeStructures consumes its period-domain results.

## Not verifiable

- none: every locator and citation the change touches was read.

Automatic checks set aside as false positives:
- The rerun of the check that counts changes outside this roadmap's folder (which guards against edits to other roadmaps) counted 86; they are the other roadmap folders this pull request revises, each reviewed on its own.
- The citation resolver's lead `dim.trg` is Scholze's dimension notation, in untouched text of HS0.3.

## Source issues

- none

## For the human reviewers

- none
