# Review of ModularityAndLanglandsExtensions (pull request #4629 at e08abbd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 22 changed lines since `66d1f26`. The eleven changed lines repoint citations of AutomorphicGaloisRepresentationsPartII Layer AG2.6 to its §§AG2.6.11–AG2.6.13 and of SerreModularityByCompatibleSystems Layer S7 to its §§S7.6–S7.7. Each id exists at this head and states what the citing sentence uses, the dependency check and the elaboration of `Suggested.lean` are clean, and there is no finding. There are two small corrections and one format note, all on untouched text from `main` and none blocking; nothing is left for a human to decide.

## C01 — Untouched text: §1.2 cites AutomorphicFormsOnReductiveGroups §5.8 and an anchor `#anemic-eigensystems` for the shared eigensystems, which are that roadmap's §5.8a

A reader who follows the link in the body of §1.2 (line 172) or the needs item "AutomorphicFormsOnReductiveGroups §5.8/anemic-eigensystems" (line 205) reaches §5.8, "Residual and torsion Hecke eigenclasses", or no anchor at all: that README has no `anemic-eigensystems` anchor, and the anemic eigensystems with their cofinite agreement relation are defined in §5.8a, "Universal anemic presentation and eigensystems", with the Galois eigensystems in §5.8b. The smallest change is to cite §§5.8a–5.8b and link `#58a-universal-anemic-presentation-and-eigensystems`. The pull request does not change this text, which is `main`'s.

## C02 — Untouched text: the needs lines of §§5.7 and 5.8 cite EnhancedDerivedSheaves E5 for stable categories and Ind-completion, but that roadmap's Layer E5 is the compatibility of its enhancements

EnhancedDerivedSheaves' Layer E5, "Compatibility of the enhancements", compares its descriptions with one another. Ind-completion and compact generation are its §E5:presentability.1 and stability is its §E0.4. The needs line of §5.9 already cites "E5:presentability and E5:abstract". The smallest change is "EnhancedDerivedSheaves E0 and E5:presentability" in the needs line of §5.7 (line 2686) and "EnhancedDerivedSheaves E0.4 and E5:presentability" in that of §5.8 (line 2728). These clauses are `main`'s; the change edits other words of the same two lines.

## N01 — Untouched text: the supplier contracts do not name LocalGaloisDeformationRings §3.4

The needs line of §2.53 (line 1261) cites LocalGaloisDeformationRings §3.4. The supplier contracts name that roadmap's §§0.4 and F.2.5, and its Hodge-type loci only in prose. One line naming §3.4 would make the two agree.

## Previous review

The previous AI review of this folder read the same folder text (the folder has not changed since the head it read) and had no finding. It made two small corrections and one format note, all on untouched text.

- C01 (§1.2 cites AutomorphicFormsOnReductiveGroups §5.8 and a missing anchor): not repaired. "§5.8/anemic-eigensystems" still stands at lines 172 and 205; untouched text, carried as C01 above.
- C02 (needs lines of §§5.7 and 5.8 cite EnhancedDerivedSheaves E5): not repaired. "EnhancedDerivedSheaves E0 and E5" (line 2686) and "EnhancedDerivedSheaves E5, stable categories and Ind-completion" (line 2728) still stand; untouched clauses, carried as C02 above.
- N01 (LocalGaloisDeformationRings §3.4 absent from the supplier contracts): not repaired; untouched text, carried as N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §5.7 relative curves ← §AG2.6.11 | `E` ramified over `ℚ_p`; `E=𝔽_q((π))`; untilt divisor | both texts: `W_{O_E}(R⁺)` resp. `R⁺[[π]]`; `Div¹=Spd(E)/φ^ℤ`; untilt has degree 1, twice it degree 2; no adic map `X→S` in either | agree | none |
| §5.7 bundles and Hecke action ← §AG2.6.12 | `G=G_m`; `q=11,ℓ=5`; `q=3,ℓ=5` | strata indexed by `ℤ`, all kept; `11≡1 mod 5`, so `√11∈ℤ₅`; squares mod 5 are 1, 4, so `ℤ₅[√3]` is unramified quadratic; both texts take `ℤ_ℓ[√q]` | agree | none |
| §5.7 list of uses ← §AG2.6.12 | each clause | restriction/extension, compact generators, finite Newton support, integral Satake (GS0–GS4), ULA kernels, two adjunctions, fusion/coalescence/Weil actions: each stated there | all found | none |
| §5.8 integrality `ℓ∤\|π₁(Ĝ)_tor\|` vs `ℓ∤\|π₀Z(G)\|` (§AG2.6.13) | `SL_ℓ`; `PGL_ℓ`; `Sp₄, ℓ=2`; `GL_n` | `\|μ_ℓ\|=ℓ` vs `π₁(PGL_ℓ)=ℤ/ℓ`; 1 vs 1; `\|μ₂\|=2` vs `π₁(SO₅)=ℤ/2`; 1 vs `π₁=ℤ`, torsion-free | equivalent, as both texts say | none |
| §5.9 universal equivalence ← §AG2.6.13 | hypotheses side by side | both: `Λ=O_L`, `L/ℚ_ℓ(√q)` finite, `ℓ∤\|π₀Z(G)\|`, `ℓ≠p` (from AG2.6.12); finite wild level per object; characteristic 0 drops the prime restriction | agree | none |
| C-CATEGORICAL names ← §§AG2.6.11–13 | twelve names | 3 in AG2.6.11; 5 in AG2.6.12 (`BunG`, `newtonStratum`, `DLisBunG`, `HeckeModification`, `HeckeFunctor`); 4 in AG2.6.13 | 12 of 12 found | none |
| Boundary sentence ← SerreModularityByCompatibleSystems §S7.6 | `N=3`; `N=23` | `N′=15`; `N′=23`; S7.6 gives a weight-one newform of level dividing `N′` with `a_r=t_r` | "rational weight-one descent" correct | none |
| Boundary sentence ← §S7.7 | `Ind_{ℚ(√−23)}^ℚ χ`, `χ` of order 3 | conductor 23 ≥ 5, so `N′=23`; `det=(−23/·)`, odd; S7.7's Check includes the dihedral case | "odd Artin modularity" correct | none |
| §1.3 ownership vs SerreModularityByCompatibleSystems scope | Theorem 10.1(ii) | that roadmap says the irregular-system theorem is outside it; §1.3 here states it; the needs slug `S7/odd-artin-weight-one-modularity` labels §S7.7 | one owner | none |
| §1.2 shared eigensystems ← AutomorphicFormsOnReductiveGroups §5.8 | heading and anchors | §5.8 is torsion eigenclasses; eigensystems are §5.8a; no `anemic-eigensystems` anchor | wrong pointer (untouched) | C01 |
| Headline §4.34 `satoTate_elliptic` (unchanged) | `f=1`; `f=cos 2θ` | `(2/π)∫₀^π sin²θ dθ=(2/π)(π/2)=1`; `(2/π)∫₀^π cos2θ sin²θ dθ=(2/π)(−π/4)=−1/2` | a probability measure; elaborates | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.7 | AutomorphicGaloisRepresentationsPartII §AG2.6.11 | yes | yes: charts, curve, divisors, `ϖ`-independence, gluing, finite-extension comparison, fixed-field comparison | changed id |
| §5.7 | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes: `BunG`, strata, `D_lis`, Hecke stacks and functor, adjoints, fusion | changed id |
| §5.7 | EnhancedDerivedSheaves E0 and E5 | yes | E0 yes; E5 is compatibility, Ind-completion is E5:presentability.1 | untouched clause: C02 |
| §5.7 | SmoothRepresentationsOfLocalGroups SR.0d | yes | yes: derived smooth category | |
| §5.8 | AutomorphicGaloisRepresentationsPartII §AG2.6.13 | yes | yes: `Z¹/Ĝ` with stabilizers, torsor, finite-wild levels, perfect categories, integral generation | changed id |
| §5.8 | LanglandsParameterStacks §§1.5, 1.8–1.11, 1.16–1.18 | yes | yes, by headings: complete-intersection schemes, derived stacks, classicality, cotangent complexes, singularities, Hochschild operators, nilpotence | |
| §5.8 | SmoothRepresentationsOfLocalGroups §§SR.6.1–SR.6.2 | yes | yes: finite-wild parameters, finite invariant quotient | |
| §5.8 | SchemeAndStackFoundations | yes | yes: quotient stacks of smooth groupoids | |
| §5.8 | EnhancedDerivedSheaves E5 | yes | no: see C02 | untouched clause |
| §5.8 | ReductiveGroupsPartII RG2.5 | yes | yes: integral dual data | |
| §5.8 | ClassFieldTheory Layer 9 | yes | yes: the local Weil group | |
| §5.9 | AutomorphicGaloisRepresentationsPartII §AG2.6.13 | yes | yes: universal equivalence, `geometricSpectralAction`, `excursionOperator`, `semisimpleParameter` | changed id |
| §5.9 | SmoothRepresentationsOfLocalGroups §SR.6.3 | yes | yes: excursion algebra | |
| §5.9 | EnhancedDerivedSheaves E5:presentability, E5:abstract | yes | yes | |
| Scope and ownership | AutomorphicGaloisRepresentationsPartII §§AG2.6.11–AG2.6.13 | yes | yes: AG2.6.12 says the Hecke stacks and functor are owned there | changed ids |
| Scope and ownership | EllipticCurveModularityImaginaryQuadratic §§0.3, 5.1, 5.3, 8.6 | yes | as on `main` (5.3 is a bold label there) | untouched clause |
| Scope and ownership | EllipticCurveModularityImaginaryQuadraticPartII §2.5 | yes | yes: modularity over CM fields not containing `ζ₅` | untouched clause |
| Scope and ownership | LanglandsParameterStacks LP1 | yes (its Layer 1) | yes: §§1.5, 1.11, 1.16–1.18 | untouched clause |
| From Mathlib and Tau Ceti (in Exact supplier contracts) | AutomorphicGaloisRepresentationsPartII §AG2.6.13 | yes | yes | changed id |
| From Mathlib and Tau Ceti (in Exact supplier contracts) | SmoothRepresentationsOfLocalGroups SR.6; LanglandsParameterStacks LP1 | yes | yes | untouched clause |
| C-CATEGORICAL | AutomorphicGaloisRepresentationsPartII §§AG2.6.11–AG2.6.13 | yes | yes: all twelve names | changed ids |
| C-CATEGORICAL | LanglandsParameterStacks §§1.5, 1.11, 1.16–1.18 | yes | yes | untouched clause |
| Field and weight boundaries | SerreModularityByCompatibleSystems §§S7.6, S7.7 | yes, at this head | yes: weight-one descent; odd Artin modularity | ids this pull request creates |
| Field and weight boundaries | GL2AutomorphicRepresentationsAndTransfer R17.4, R17.5 | yes | as on `main`: base change; solvable Artin representations | untouched clause |

- Scope of the change: the README only, 11 lines, each a citation repointed from a layer to its sections; no heading, statement, Check or Lean declaration added, removed or changed. The record: all 6 layers and every heading at the merge base kept; the README on current `main` equals the merge base's.
- Cross-roadmap citations resolved: 5 changed ids (AG2.6.11, AG2.6.12, AG2.6.13, S7.6, S7.7) and every other supplier id on the changed lines (the rows of the citation table) at this head. AutomorphicGaloisRepresentationsPartII at this head is identical to current `main`; §§S7.6–S7.7 are created by this pull request in its own folder.
- Source locators checked against the text: none new this round. The changed lines add no locator, and the seeded sample (15 targets in Layers 2–4) lies outside changed or affected text. The README flags no locator as unverified.
- Library declarations opened: none; `Suggested.lean` is unchanged (3 declarations, elaborated types compared with §4.34: no binder lost).
- Automatic checks: all passed. Elaboration of `Suggested.lean`: the `sorry` at line 65 is the only warning. Dependency check: `depcheck: 29 roadmaps, 164 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Other open revisions of this README (#4856, #5277, #5417): no conflict in this folder; the conflicts reported with #4856 and #5277 lie in other folders. The description's sentence on citations "that name a single section's title or object" covers this folder's change, and its remaining AG2.6 citations (for example in §§2.36 and 5.9's source line) stay layer citations as that sentence says.
- No change outside the pull request's own folders (nothing outside `TauCetiRoadmap/`).

Overlap check: read AutomorphicGaloisRepresentationsPartII, ModularityAndLanglandsExtensionsPartII, PotentialAutomorphyInfrastructurePartII; nothing shared. The relative curves, Hecke categories, parameter stack and spectral action that the changed lines cite are stated once, in AutomorphicGaloisRepresentationsPartII §§AG2.6.11–AG2.6.13 (on carriers of VectorBundlesAndIsocrystals and VStackSheavesAndLisseCategories), and this roadmap owns only the comparisons of §§5.7–5.9.

Source independence: changed passages only. The 11 changed lines swap supplier ids and add no prose; one passage (the boundary sentence) was compared with one text (SerreModularityByCompatibleSystems §§S7.6–S7.7 and their Khare–Wintenberger locators), nothing shared. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: the headlines are Sato–Tate for non-CM elliptic curves over ℚ (Barnet-Lamb–Geraghty–Harris–Taylor, 2011), symmetric powers to rank five (Newton–Thorne, 2020–2022) and Ramanujan for Bianchi forms (Boxer–Calegari–Gee–Newton–Thorne, 2023). The changed §§5.7–5.9 compare with Fargues–Scholze's geometrization. Rests on the README summary and its sources.

## Not verifiable

- The Khare–Wintenberger locator under "Field and weight boundaries" ("§10.1, paragraph after Thm. 10.1, p. 20 (author copy results.pdf)") was not opened this round: the text is not in the sources cache, and the change does not touch the locator.
- The Fargues–Scholze locators of §§5.7–5.9: the text is not in the sources cache, and the changed lines do not touch these locators.

## Source issues

- none

## For the human reviewers

- none
