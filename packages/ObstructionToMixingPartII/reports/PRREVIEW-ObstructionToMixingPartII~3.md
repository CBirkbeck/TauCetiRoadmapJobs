# Review of ObstructionToMixingPartII (pull request #9331 at 5974c21)
**Verdict:** needs changes

**Summary.** Changes are needed because nine prerequisites of actions remain hidden from dependency resolution and have no supplier roadmap on main or at an open pull-request head. The new Layer 0 repairs the earlier missing foundation for readiness and the stock of a stage; the source comparisons and mathematical tests below found no further defect. There is one small correction to the description and no format note. No additional scope or licence decision is requested.

## R01 (P2) — Nine prerequisites of actions are still omitted from dependency resolution

An implementer cannot obtain the internal types, legality, scales and length-category maps required by §1.1 from the suppliers available to this pull request. In `TauCetiRoadmap/ObstructionToMixingPartII/README.md`, the needs line of §1.1, line 214, and its Dependencies paragraph, line 417, cite HyperfiniteLengthCategories §§2.4, 2.5, 4.9, 4.10, HyperfiniteLengthCategoriesPartII §1.2, and HyperfiniteLengthCategoriesPartIII §§1.2, 2.4, 3.9, 3.12 without section signs. The Conventions, line 42, expressly prescribe “written in the same way without the sign”. These three suppliers are earlier in the merge order, but none has a roadmap on main or in an open pull request; the corresponding texts are designs only. For example, maps are in `packages/HyperfiniteLengthCategoriesPartIII/design/README.md`, §3.12, line 463, rather than a supplier roadmap. The contracts at lines 840–854 therefore do not provide an available dependency.

Adding only the section signs in a probe makes section resolution change from zero findings to nine `UNRESOLVED` lines, each saying “no roadmap has that name”. This is the unresolved part of the earlier R02: removing the 34 SimultaneousArithmeticRealization citations repaired that part, but these nine remain. Write every supplier citation with its section sign, including these 18 occurrences across the needs line and Dependencies, and remove the exception in the Conventions. Resolve the exposed prerequisites against available supplier roadmap texts, or state the required general foundations in sections here with their intended owners named; a design alone cannot supply the merging roadmap.

## C01 — The description still describes the earlier dependency and Lean-file state

The description says “everything else named in the README is a consumer, not a prerequisite”, but HyperfiniteLengthCategories and its Parts II and III are prerequisites absent from its supplier list. Its claim that the Lean file states definitions and theorems and its mention of `sorry` warnings also describe no declaration in this head: `Suggested.lean` declares nothing and elaborates without output. The description also omits the newly local foundation and the replacement of SimultaneousArithmeticRealization as a supplier.

Replace those sentences with: “This PR adds ObstructionToMixingPartII, including Layer 0's foundations for cells, stocks, tables, sectors and readiness; environments and Up/Close come from ObstructionToMixing §0.28. It also requires HyperfiniteLengthCategories and its Parts II and III, whose cited sections are currently designs. Suggested.lean declares no theorem because the headline carriers are absent at the pins, and its build produces no warning.” Update the supplier sentence again when R01 is resolved.

## Verified sound

Earlier findings: R01 **repaired**. The head says “The cells, bricks, stocks, signed cell tables, scalars and readiness on which every layer rests are stated in Layer 0” (README line 16); §§0.23–0.26 actually state them, and ObstructionToMixing §0.28 supplies environments and Up/Close. Earlier R02 **partly repaired**: the 34 SimultaneousArithmeticRealization needs citations are gone; “without the sign” remains for the nine length-category citations (line 42), now R01. Earlier C01 **not repaired**: the quoted consumer-only sentence remains, now C01.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions: composition | a = E₁₀, b = E₀₀ | ab = E₁₀; ba = 0. Transposes: E₀₀E₀₁ = E₀₁; E₀₁E₀₀ = 0 | distinguishes the opposite law | none |
| 0.23(a): rectangle and core | one width 2; σ = 0, 1, 2 | core widths 2, 0, −2; boxes interval, singleton, empty | solidity is necessary for positive volume | none |
| 0.23(b)–(d): good data and Fits | d = 1000, s = 10⁻⁶, M = zmin = 10⁶⁰⁰⁰ | width = 1/M = s¹⁰⁰⁰; payload = 10⁻¹²⁰⁴⁸⁰⁰⁰; one-slot Fits true, empty-slot Fits false | advertised example satisfies all bounds | none |
| 0.24: table signs and colours | nonzero G ≥ 0; swap different colours | activation(−G) = activation(G); negative entry −1 violates Ready; wrong-colour post changes tag difference | sign and colour conditions essential | none |
| 0.25(a), (b), (f): sectors and mass factors | t = 0, 1; z = 0 | tag widths ε, 0; rectangle volumes vol·ε⁶, 0; factor identity at z = 0 gives 0 = 0 | t < 1 excludes collapsed sector | none |
| 0.25(c): tilted sector | f(p) = p₁; c₁ = 1, c∗ = 0; all widths 1 | nonzero p₁ = 1, p∗ = 0 satisfies inequalities; r·dir(u) with p∗ = 0 equals 0 | w∗ < c∗ is essential | none |
| 0.25(d): brick/cell separation | witness environment; p∗ = 1 | brick active coordinate ≥ ½·10⁶⁰¹²⁰; cell tag ≤ 2000 | sectors separated | none |
| 0.25(e), (g): norm and mass estimates | d = 1000, s = 10⁻⁶ | √1007·s⁻¹⁰ ≤ 2√1000·s⁻¹⁰ ≤ s⁵⁰⁰√1000·s⁻⁹⁵⁰; (d+8)s = 0.001008 < 1 | exponents and density d+8 agree | none |
| 0.26(a): recentered tags | arbitrary h; forbidden σ_H = 1 | h − h = 0, versus 1 without Fits | Fits supplies σ_H = 0 | none |
| 0.26(b): range | active tag; double normalized p and q | T ≤ 2; error ≤ 2δs¹⁰+2εδ ≤ δs⁸; doubling gives 2(1−s⁸)δ > (1+s⁸)δ | normalization essential | none |
| 1.1: action laws and API | V = 0; constant scalar = id on V ≠ 0 | zero object's maps are 0; additivity forces id = id+id, hence id = 0 | laws agree with Action; supply unresolved | R01 |
| 1.2: closure | all signed partial permutations on two same-colour slots | 17 matrices; 289 products, 0 outside class; identity+identity has entry 2 | product closure; sums need their hypothesis | none |
| 1.3: panels and packing | I empty; two pieces sharing an input | columns bound forces J empty; full inputs empty; shared input violates split even with disjoint outputs | empty pack valid; split is substantive | none |
| 1.4: weights | X = Y₁ = Y₂ = {x}; no slots | c ≤ c+c = 2c; empty total 0 | cover bound tolerates overlap; positivity needs Fits | none |
| 1.5(a), (b): frames | z = 0; d = 1000, s = 10⁻⁶ | radius(0) = dens(0) = 0; 1008·10⁻³⁰⁰⁰ ≤ 10⁻²⁹⁸⁸ | boundary handled; positive z required for comparison | none |
| 1.5(c)–(e): normalization | t_a = p_a = 2; valid unit tag | nonunit error = 3; valid estimate εs⁵⁰; 8εM² ≤ 8M⁻⁸ ≤ s¹⁵ | unit-tag and smallness assumptions necessary | none |
| 1.6: panel frames | t = 10 and t = s | output level 11z ≤ M/s¹⁰; tw ≥ s/M ≥ s¹⁰/M; 2d ≤ s⁻³ | covers and frame bounds agree | none |
| 1.7(a), (b): certificate | s = 10⁻⁶; t = 1/2 | q = 10⁻¹²; 7 ≤ 12 axes; block budget s⁹⁹⁰; row factor (3/2)⁸ = 6561/256 | matches certificate specification | none |
| 1.7(b): tolerance | tol ≥ s, including tol = 2 | RHS−(1−tol) = tol/4−10⁴s²+¾·10⁴s²tol ≥ 0; s⁴⁹⁸+s² ≤ s/4 | large tolerances cause no sign error | none |
| 1.7(c): panel activation, headline | D empty; empty input pack | mass = claim = 0; positive total ≤ exp(tol/2)·0 is false | empty-repeat case valid; no vacuous activation shortcut | none |
| 2.8: layers and counts | L = 1/32 outside hypotheses; first echo | H = 1 > 17/32; valid L ≥ 1 gives H ≤ 17L; echo₁ = 65536 | lower bound on L used | none |
| 2.8: cardinal budgets | products of counted objects | forks·shares ≤ zmin⁴²⁰; batches·nodes ≤ zmin⁴⁶⁰; sum ≤ zmin⁵⁰⁰ | slot budget consistent | none |
| 2.9: tags | layer 3; base shape; blue step | hub (0,0,1,0,0,0); base (0,1,w,0,0,0); blue adds (0,0,0,1,0,0) | direction and parity agree | none |
| 2.10(a), (b): lights and counts | minimum t_r and span | span ≥ 1/(404dK); target ≤ 40400K; pitches ≤ 4zmin⁴ ≤ zmin¹⁰ | budgets close | none |
| 2.10(c): stock fits, headline | self-cable; dummy shifted at H | self-plug shifts and widths 0; dummy active shift 1; H-shift 1 would violate Fits | fallback brick and zero H-shift essential | none |
| 3.11: bobbins and cables | jumps 1/4 and 10; empty source | widths between κz/8 and 20κz; Close(a,0,y) forces y = 0 | empty source forces empty target; nonempty drum condition used | none |
| 3.12: ready bridges, headline | successive layers | 4^(8j)·4^(dj)/4^((d+8)j) = 1; H/(H−1) ≤ 1+1/(2L) ≤ exp(1/(2L)) | layer masses constant; missing top within tolerance | none |
| 3.13: masks, attics and halls | P = 2 | level ratios 2, 2, 4; jumps 1, 1, 3; link shifts +1, −1; red shift ±1 | sends conditions match | none |
| 3.14: padded parade, headline | X = Z empty; each source-slot kind | star = 0; hub input chooses over or down; stage input chooses star or up, exactly once | split cover and seat restriction hold | none |
| 3.15: ready walk, headline | diagonal, hub-to-hub entries | diagonal = 0; hub-to-hub = 0; nonzero edge has equal node and opposite house | matches walk_ready and walk_edge | none |
| 4.16: stakes, headline | all nodes; board count bound | stake(all) = 1/2; coin ≥ 1/(4A²) ≥ A⁻³; accumulated width (d+1)s⁴⁸⁰ ≤ s⁴⁵⁰ | normalization and comparison agree | none |
| 4.17: switches | two-slot swap; empty partial bijection | swap² = diag{1,2}; empty² = 0; op π = matrix of inverse partial equivalence | native matrix convention accounted for | none |
| 4.18: baskets | four shares; sizes (2,1), (3,2) | Advance sizes 3 and 1; densities 3/8 and 1/8; empty exchange has zero matrix | both branches and exchange hold | none |
| 4.19: scene estimates | N = 2⁴⁰ | N = 1099511627776 ≥ 20000000; (log 2)³ ≈ 0.333025 > 2/N ≈ 1.819·10⁻¹² | numerical losses fit stated tolerances | none |
| 4.20(a): clips and flags | k = 0, m | factor k/m = 0, 1; stakes 0, scene stake times frequency | cylinder nonemptiness prevents 0/0 | none |
| 4.20(b), (c): input and head | row bound; error aggregation | stake(input) ≤ 1/rows ≤ A/rows; 2s⁴⁵⁰+A⁻³⁸ ≤ A⁻³⁵; stake(t)/A³⁵ ≤ A⁻³⁰ | stated bounds follow | none |
| 4.21(a): atlas sizes | extreme dial ratios | ν ≥ (3/5)s⁻⁵⁰⁰ ≥ s⁻⁴⁵⁰; ν ≤ (5/3)s⁻⁵⁰⁰+1 ≤ s⁻¹⁰⁰⁰⁰ | every board covered | none |
| 4.21(b), (d): lost stake, headline | C/I ≤ 1; maximal scene stake | lost ≤ ½A⁻¹²⁰ ≤ A⁻¹⁰⁰; ratio of bounds = ½A⁻²⁰ | uniform in every regular suite; existence supplied | none |
| 4.21(c): balance | price ratio substituted; empty mean control | 2α·R/(2I(1+t)⁸) = αR/(I(1+t)⁸); empty mean 0 fails Close to y>0 | main terms cancel; bypass ≥ 1 prevents empty mean | none |
| 4.22(1), (2) | manuscript Definitions 8.5, 8.6 | source: multiple stack objects and trimmed tiles; head: one V and votes | comparison, not identity of notions | none |
| 4.22(3) | manuscript Definitions 8.7–8.9 | g = 6 gives g+2 = 8; source l/b ≥ exp(d^0.35), head pairs ≤ s²¹⁰⁰⁰·columns | differing conditions explicitly retained | none |
| 4.22(4) | manuscript Theorem 12.9 | source rank = volume; head Ready plus a later mask-length theorem | no claim to prove manuscript theorem here | none |
| 4.22(5), (6) | manuscript §12.4.2 | source Q ratio 2, head ratio 4; both parity tags 0,1; different layer counts | comparison correct | none |
| 4.22(7) | manuscript repeated copies | source doubles discrepancy; head Advance adds fixed cardinal modulo total | comparison correct | none |
| 1.1 supplier references | insert signs, change no mathematics | head resolution: 0 findings; signed references: 9 unresolved prerequisites | dependency omission reproduced | R01 |

The following table resolves every cross-roadmap citation on a needs line. File references are to the indicated supplier's README at its named open head; design entries are not available supplier roadmaps.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.23 | ObstructionToMixing §0.28 | #9253 at b5de37a | yes: environments; Up and Close | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 56 |
| 0.23 | PressureLawsAndTaggedPacketsPartIV §5.10 | #8422 at 9924448 | yes: sectors, cones, angular density and mass | `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartIV/README.md`, line 465 |
| 0.24 | PressureLawsAndTaggedPacketsPartIV §5.10 | #8422 at 9924448 | yes: sectors, cones, angular density and mass | `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartIV/README.md`, line 465 |
| 0.24 | ActivationOfProjectedProductsPartII §4.14 | #8982 at 493e61a | yes: problems, matrix certificates and knots | `TauCetiRoadmap/ActivationOfProjectedProductsPartII/README.md`, line 486 |
| 0.25 | ObstructionToMixing §0.28 | #9253 at b5de37a | yes: environments; Up and Close | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 56 |
| 0.25 | PressureLawsAndTaggedPacketsPartIV §5.10 | #8422 at 9924448 | yes: sectors, cones, angular density and mass | `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartIV/README.md`, line 465 |
| 1.1 | ObstructionToMixing §0.28 | #9253 at b5de37a | yes: environments; Up and Close | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 56 |
| 1.1 | HyperfiniteLengthCategories 2.4 | design only; no main/open roadmap | design states the requested notion; unavailable supplier | R01; `packages/HyperfiniteLengthCategories/design/README.md`, line 159 |
| 1.1 | HyperfiniteLengthCategories 2.5 | design only; no main/open roadmap | design states the requested notion; unavailable supplier | R01; `packages/HyperfiniteLengthCategories/design/README.md`, line 204 |
| 1.1 | HyperfiniteLengthCategories 4.9 | design only; no main/open roadmap | design states the requested notion; unavailable supplier | R01; `packages/HyperfiniteLengthCategories/design/README.md`, line 382 |
| 1.1 | HyperfiniteLengthCategories 4.10 | design only; no main/open roadmap | design states the requested notion; unavailable supplier | R01; `packages/HyperfiniteLengthCategories/design/README.md`, line 423 |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | design only; no main/open roadmap | design states the requested notion; unavailable supplier | R01; `packages/HyperfiniteLengthCategoriesPartII/design/README.md`, line 697 |
| 1.1 | HyperfiniteLengthCategoriesPartIII 1.2 | design only; no main/open roadmap | design states the requested notion; unavailable supplier | R01; `packages/HyperfiniteLengthCategoriesPartIII/design/README.md`, line 115 |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.4 | design only; no main/open roadmap | design states the requested notion; unavailable supplier | R01; `packages/HyperfiniteLengthCategoriesPartIII/design/README.md`, line 191 |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.9 | design only; no main/open roadmap | design states the requested notion; unavailable supplier | R01; `packages/HyperfiniteLengthCategoriesPartIII/design/README.md`, line 391 |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.12 | design only; no main/open roadmap | design states the requested notion; unavailable supplier | R01; `packages/HyperfiniteLengthCategoriesPartIII/design/README.md`, line 463 |
| 1.3 | ObstructionToMixing §0.28 | #9253 at b5de37a | yes: environments; Up and Close | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 56 |
| 1.4 | ObstructionToMixing §0.28 | #9253 at b5de37a | yes: environments; Up and Close | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 56 |
| 1.5 | ObstructionToMixing §0.28 | #9253 at b5de37a | yes: environments; Up and Close | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 56 |
| 1.5 | PressureLawsAndTaggedPacketsPartIV §5.10 | #8422 at 9924448 | yes: sectors, cones, angular density and mass | `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartIV/README.md`, line 465 |
| 1.7 | ObstructionToMixing §0.28 | #9253 at b5de37a | yes: environments; Up and Close | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 56 |
| 1.7 | ActivationOfProjectedProductsPartII §4.14 | #8982 at 493e61a | yes: problems, matrix certificates and knots | `TauCetiRoadmap/ActivationOfProjectedProductsPartII/README.md`, line 486 |
| 1.7 | PressureLawsAndTaggedPacketsPartIV §5.10 | #8422 at 9924448 | yes: sectors, cones, angular density and mass | `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartIV/README.md`, line 465 |
| 2.8 | ObstructionToMixing §0.28 | #9253 at b5de37a | yes: environments; Up and Close | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 56 |
| 2.8 | ObstructionToMixing §1.1 | #9253 at b5de37a | yes: stage and numerical bounds | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 122 |
| 2.8 | ObstructionToMixing §1.2 | #9253 at b5de37a | yes: shapes and counts | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 147 |
| 2.8 | ObstructionToMixing §1.3 | #9253 at b5de37a | yes: dials and their bounds | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 171 |
| 2.8 | ObstructionToMixing §1.7 | #9253 at b5de37a | yes: frequencies and rounding | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 285 |
| 2.8 | ObstructionToMixing §2.8 | #9253 at b5de37a | yes: boards and push | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 323 |
| 2.8 | ObstructionToMixing §3.13 | #9253 at b5de37a | yes: rises and price ratios | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 510 |
| 2.8 | ObstructionToMixing §5.24 | #9253 at b5de37a | yes: steps and board counts | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 819 |
| 2.8 | ObstructionToMixing §5.26 | #9253 at b5de37a | yes: media and cylinder cardinalities | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 860 |
| 2.9 | ActivationOfProjectedProductsPartII §4.14 | #8982 at 493e61a | yes: problems, matrix certificates and knots | `TauCetiRoadmap/ActivationOfProjectedProductsPartII/README.md`, line 486 |
| 2.9 | ObstructionToMixing §1.1 | #9253 at b5de37a | yes: stage and numerical bounds | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 122 |
| 2.9 | ObstructionToMixing §1.2 | #9253 at b5de37a | yes: shapes and counts | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 147 |
| 2.9 | ObstructionToMixing §1.3 | #9253 at b5de37a | yes: dials and their bounds | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 171 |
| 2.9 | ObstructionToMixing §2.8 | #9253 at b5de37a | yes: boards and push | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 323 |
| 2.9 | ObstructionToMixing §5.24 | #9253 at b5de37a | yes: steps and board counts | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 819 |
| 2.10 | ActivationOfProjectedProductsPartII §4.14 | #8982 at 493e61a | yes: problems, matrix certificates and knots | `TauCetiRoadmap/ActivationOfProjectedProductsPartII/README.md`, line 486 |
| 2.10 | ObstructionToMixing §1.1 | #9253 at b5de37a | yes: stage and numerical bounds | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 122 |
| 2.10 | ObstructionToMixing §3.13 | #9253 at b5de37a | yes: rises and price ratios | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 510 |
| 2.10 | ObstructionToMixing §3.14 | #9253 at b5de37a | yes: cut, span and target bounds | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 538 |
| 2.10 | ObstructionToMixing §3.15 | #9253 at b5de37a | yes: rows, columns and comparisons | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 564 |
| 2.10 | ObstructionToMixing §3.17 | #9253 at b5de37a | yes: passes and tile assignment | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 614 |
| 2.10 | ObstructionToMixing §3.18 | #9253 at b5de37a | yes: y-tiles and retained sets | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 642 |
| 2.10 | ObstructionToMixing §5.24 | #9253 at b5de37a | yes: steps and board counts | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 819 |
| 2.10 | ObstructionToMixing §5.26 | #9253 at b5de37a | yes: media and cylinder cardinalities | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 860 |
| 3.11 | ObstructionToMixing §0.28 | #9253 at b5de37a | yes: environments; Up and Close | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 56 |
| 3.11 | ObstructionToMixing §1.1 | #9253 at b5de37a | yes: stage and numerical bounds | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 122 |
| 3.12 | ObstructionToMixing §0.28 | #9253 at b5de37a | yes: environments; Up and Close | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 56 |
| 3.12 | ObstructionToMixing §1.1 | #9253 at b5de37a | yes: stage and numerical bounds | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 122 |
| 3.13 | ObstructionToMixing §0.28 | #9253 at b5de37a | yes: environments; Up and Close | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 56 |
| 3.13 | ObstructionToMixing §1.1 | #9253 at b5de37a | yes: stage and numerical bounds | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 122 |
| 3.13 | ObstructionToMixing §1.3 | #9253 at b5de37a | yes: dials and their bounds | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 171 |
| 4.16 | ObstructionToMixing §0.28 | #9253 at b5de37a | yes: environments; Up and Close | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 56 |
| 4.16 | ObstructionToMixing §1.1 | #9253 at b5de37a | yes: stage and numerical bounds | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 122 |
| 4.16 | ObstructionToMixing §1.5 | #9253 at b5de37a | yes: lanes and prices | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 228 |
| 4.16 | ObstructionToMixing §1.6 | #9253 at b5de37a | yes: unit, signal and price comparisons | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 256 |
| 4.16 | ObstructionToMixing §1.7 | #9253 at b5de37a | yes: frequencies and rounding | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 285 |
| 4.16 | ObstructionToMixing §5.24 | #9253 at b5de37a | yes: steps and board counts | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 819 |
| 4.16 | ObstructionToMixing §5.26 | #9253 at b5de37a | yes: media and cylinder cardinalities | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 860 |
| 4.19 | ObstructionToMixing §0.28 | #9253 at b5de37a | yes: environments; Up and Close | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 56 |
| 4.19 | ObstructionToMixing §1.1 | #9253 at b5de37a | yes: stage and numerical bounds | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 122 |
| 4.19 | ObstructionToMixing §1.6 | #9253 at b5de37a | yes: unit, signal and price comparisons | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 256 |
| 4.20 | ObstructionToMixing §0.28 | #9253 at b5de37a | yes: environments; Up and Close | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 56 |
| 4.20 | ObstructionToMixing §1.1 | #9253 at b5de37a | yes: stage and numerical bounds | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 122 |
| 4.20 | ObstructionToMixing §1.7 | #9253 at b5de37a | yes: frequencies and rounding | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 285 |
| 4.20 | ObstructionToMixing §3.13 | #9253 at b5de37a | yes: rises and price ratios | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 510 |
| 4.20 | ObstructionToMixing §3.15 | #9253 at b5de37a | yes: rows, columns and comparisons | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 564 |
| 4.20 | ObstructionToMixing §3.18 | #9253 at b5de37a | yes: y-tiles and retained sets | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 642 |
| 4.20 | ObstructionToMixing §4.19 | #9253 at b5de37a | yes: retention estimates | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 682 |
| 4.20 | ObstructionToMixing §4.20 | #9253 at b5de37a | yes: regular suites and existence | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 706 |
| 4.20 | ObstructionToMixing §4.21 | #9253 at b5de37a | yes: Good and frequency bound | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 730 |
| 4.20 | ObstructionToMixing §5.24 | #9253 at b5de37a | yes: steps and board counts | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 819 |
| 4.20 | ObstructionToMixing §5.26 | #9253 at b5de37a | yes: media and cylinder cardinalities | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 860 |
| 4.20 | ObstructionToMixing §5.27 | #9253 at b5de37a | yes: passes and charts | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 887 |
| 4.20 | ActivationOfProjectedProductsPartII §4.14 | #8982 at 493e61a | yes: problems, matrix certificates and knots | `TauCetiRoadmap/ActivationOfProjectedProductsPartII/README.md`, line 486 |
| 4.21 | ObstructionToMixing §0.28 | #9253 at b5de37a | yes: environments; Up and Close | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 56 |
| 4.21 | ObstructionToMixing §1.1 | #9253 at b5de37a | yes: stage and numerical bounds | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 122 |
| 4.21 | ObstructionToMixing §1.3 | #9253 at b5de37a | yes: dials and their bounds | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 171 |
| 4.21 | ObstructionToMixing §3.13 | #9253 at b5de37a | yes: rises and price ratios | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 510 |
| 4.21 | ObstructionToMixing §3.15 | #9253 at b5de37a | yes: rows, columns and comparisons | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 564 |
| 4.21 | ObstructionToMixing §4.19 | #9253 at b5de37a | yes: retention estimates | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 682 |
| 4.21 | ObstructionToMixing §4.20 | #9253 at b5de37a | yes: regular suites and existence | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 706 |
| 4.21 | ObstructionToMixing §4.21 | #9253 at b5de37a | yes: Good and frequency bound | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 730 |
| 4.21 | ObstructionToMixing §5.26 | #9253 at b5de37a | yes: media and cylinder cardinalities | `TauCetiRoadmap/ObstructionToMixing/README.md`, line 860 |

- Sources: all 15 seeded sections checked, plus the remaining 11 sections; 25 formal-library target groups and seven manuscript comparison items read at their locators, including five additional definition/route passages beyond the seeded sample.
- Libraries: opened the matrix definition and five cited matrix laws in `Mathlib/Data/Matrix/PEquiv.lean` (lines 57–135), four inverse/identity laws in `Mathlib/Basic/PEquiv.lean` (126, 226, 244, 254), and the finite-set/bijection laws in `Mathlib/Data/Finset/Card.lean` (679), `Mathlib/Data/Fintype/Card.lean` (134) and `Mathlib/Data/Fintype/EquivFin.lean` (142).
- Analytic inputs: opened six named inputs in `Mathlib/MeasureTheory/Measure/Lebesgue/Basic.lean` (236), `Mathlib/Topology/Order/Compact.lean` (255, 273), `Mathlib/MeasureTheory/Integral/Bochner/Set.lean` (758), `Mathlib/Analysis/Normed/Group/Basic.lean` (889, additive translation) and `Mathlib/Algebra/BigOperators/Finprod.lean` (416, additive translation); rounding bounds were read in `Mathlib/Algebra/Order/Floor/Semiring.lean` (47, 63, 179, 357).
- Cross-roadmap needs citations: 86 occurrences compared; 77 resolve to three earlier open suppliers, 9 are design-only citations covered by R01.
- Automatic checks: every check passed at this head, including the targeted build, dependency check, section check and supplier-gap check; independent dependency/section reruns gave the outputs below. The unsigned-reference probe exposes the omission; no failed head check is set aside.
- Lean: `lake env lean` on `TauCetiRoadmap/ObstructionToMixingPartII/Suggested.lean` succeeded with no output; zero declarations, so zero signature-expansion and one-tactic candidates. All four headline groups are named with missing carriers in the module docstring.
- Scope of change: new roadmap, 932 added lines and no outside-folder change; no base items or fingerprints removed; metadata has `topic = "math.CO"` and `core = true`.
- Filed text: 22 sections compared (board issue 41707); departures: none. The supplier relocation implements earlier R01; the filed formulas, hypotheses, statuses and seven comparison items remain.

Dependency check output:

```text
depcheck: 166 roadmaps, 927 edges, 0 problem(s)
```

Section check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ObstructionToMixing (#9253 at b5de37a); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 493e61a)
sections: 0 finding(s) against f2487899adc0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The citation probe's nine unresolved references are exactly the nine design-only rows above. Its summary was:

```text
sections: 9 finding(s) against a1e3d26ea26b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Downstream use: panel activation, six clauses: valid environment → ObstructionToMixing §0.28; fitting stock → §0.23; packed input → §1.3; input-weight inequality → §1.4; arbitrary admissible repeats and certificates → §0.24 and ActivationOfProjectedProductsPartII §4.14; claimed Ready bound → §1.7. Its carriers require the sector/certificate constructions, rather than a few simple definitions at the pins.

Downstream use: fitting stage stock and ready gates, six clauses: stage and arbitrary medium → ObstructionToMixing §§1.1, 5.26(e), 5.27(d); cells and finite stock → §§2.8–2.10; Fits → §2.10(c); input coverage and tolerance 1/L → §3.12; padded star agrees on seats → §3.14; ready walk with equal-node/opposite-house edges → §3.15. These are the stock and gate inputs named by ObstructionToMixingPartIII; its action carrier additionally needs §1.1 and the prerequisites in R01.

Downstream use: stake estimates and lost stake of regular suites, six clauses: board and price → ObstructionToMixing §§1.5–1.6, 2.8; stake and coin → §4.16; scale comparison → §4.16(c); every one-bit step and medium → ObstructionToMixing §§5.24, 5.26; regular suite existence → ObstructionToMixing §4.20 and §4.21(a), (d) here; uniform loss bound → §4.21(b). The pinned libraries have no stage/media/regular-suite carriers; no free-predicate substitute is warranted.

Beyond the filed text: Layer 0's foundation and direct range proof, the action API, the explicit passage to every medium, switches for arbitrary stocks, atlas sizes for every board, and the discriminating Checks and worked values. These preserve the filed specializations; none replaces a filed result.

Overlap check: read ObstructionToMixingPartIII (#9311), ObstructionToMixing (#9253), ActivationOfProjectedProductsPartV (#8490), SimultaneousArithmeticRealizationPartII (#8905), and ActivationOfProjectedProductsPartII (#8982); the main-vocabulary and result-heading lists contain no candidates. Stage/media/price objects belong to ObstructionToMixing; activation problems and certificates to ActivationOfProjectedProductsPartII; matrix laws to Mathlib; actions, panels, packed pieces, stage stock, ready gates and stakes to this roadmap. Part III consumes these rather than owning them (its README lines 830–855); Part V's certificate grids and activation inequality are distinct (its README lines 614–639); SimultaneousArithmeticRealizationPartII's table operator consumes basic tables and does not define them (its README lines 790–805). The intended SimultaneousArithmeticRealization owner has no main/open roadmap; Layer 0 states the missing foundation under the ownership rule. No second copy or conflicting open change was found.

Source independence: 32 target/comparison passages compared with two sources; no copied prose or reused tables found. OAI26lib supplies 25 of 32 target-locator groups. The formal source is a module collection rather than a chaptered text. Its module dependencies were compared with the five mathematical layers: §§1.7, 2.10, 3.12 and 3.14 explicitly force the foundation–panel–stock–padding order, while the stake construction uses counts independently of readiness. This is not a chapter-by-chapter manuscript plan; OAI26TSF's contents (printed p. 15) put the relevant material in §§8 and 12, which this roadmap combines and distinguishes. No external formal declaration is reproduced in Suggested.lean.

Research link: The README and OpenAI's 2026 formal collection connect the fitting stock, readiness and stakes to the obstruction-to-mixing veto (Geo/Relative.lean, relative; Production.lean, production), used as an input to its arithmetic assemblies for elliptic L-functions, rank/order of vanishing and Tate–Shafarevich finiteness. This connection is to the formal collection, not a verified refereed publication.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI mathematics collection and the publication/importance tests here. Its formal library carries the headline targets; the manuscript is an OpenAI 2026 preprint, not a journal publication. The subject is combinatorial and geometric mathematics. No source author or repository owner matches CBirkbeck; finite sums and matrices connect its foundation to Mathlib.

## Not verifiable

- The upstream OpenAI development was read at commit 25d68c0, not rebuilt; its cited statements and relevant proof steps were read, not independently kernel-checked in that checkout.
- HyperfiniteLengthCategories and its Parts II and III have readable designs but no supplier roadmap on main or at an open head; their availability is R01, not an unverified mathematical allegation.

## Source issues

- none

## For the human reviewers

- none
