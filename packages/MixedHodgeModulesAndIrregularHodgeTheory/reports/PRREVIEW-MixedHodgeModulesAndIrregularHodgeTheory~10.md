# Review of MixedHodgeModulesAndIrregularHodgeTheory (pull request #6898 at ff443dc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 43 changed lines since `8643c41`. I checked the two added sections, 1.6 and 1.7, and the six added list lines against Brav–Bussi–Dupont–Joyce–Szendrői §2.6 and Verdier's *Classe d'homologie associée à un cycle* §§3.1–3.2, resolved every supplier citation they make, recomputed their Checks, and checked the previous review's finding and corrections one by one: the finding (the normalization of 1.7 without `d = 0`) is repaired, and so are its five corrections on the added text. No finding remains. There are three small corrections (two on untouched text) and one format note (on untouched text), none blocking; nothing is left for a human to decide.

## C01 — The adjunction sentence of 1.6 does not say between which categories `f^!` is right adjoint to `Rf_!`, nor whether its two conditions are alternatives

The sentence (line 151) reads "Prove that this `f^!` is right adjoint to `Rf_!` when `f` is proper, and when `X` and `Y` are paracompact and locally contractible." Two things leave an implementer guessing. First, `f^! = D_X f^* D_Y` is defined on the constructible categories only, while for a holomorphic map that is not proper `Rf_!` leaves them (the section's own third Check, and the sentence two lines later that asserts nothing for such maps); so the adjunction cannot be one between `D^b_c(X, Λ)^an` and `D^b_c(Y, Λ)^an`. Second, "when … , and when …" can be read as two cases or as two conditions to hold together. What is true, and what the route supports, is: in each of the two cases (`f` proper; or `X` and `Y` paracompact), for `F` in `D^b_c(X, Λ)^an` and `G` in `D^b_c(Y, Λ)^an` there is a natural isomorphism `Hom(Rf_! F, G) ≅ Hom(F, f^! G)`, the left side taken in the derived category of sheaves on `Y`. (It follows from `D_X f^* = f^! D_Y` for the right adjoint of `Rf_!` on all sheaves, and biduality on `G`.) Would you state it in that form? "Locally contractible" holds for every complex analytic space and could be dropped or kept as the supplier's hypothesis.

## C02 — Untouched text: five supplier gaps inherited from `main` are still declared (1.5 and 5.1, 3.1, 4.2, 10.5, 10.7, and the supplier contracts)

They are `gap:regular-holonomic-stability`, `gap:rational-complex-local-system-dictionary`, `gap:holonomic-specializability`, `gap:normal-semigroup-cohen-macaulay` and `gap:toric-rounded-vanishing`. In a separate change, state each in its supplier as a new section at the end of the layer the gap names (SpringerResolutionAndCharacteristicCycles Layer H for the two holonomic ones, ComplexComparisonPartII Layer C6, GroebnerGeometry's layer of §G2, AnalyticToricGeometryPartII Layer 0) and cite that section; a statement special to this roadmap would be stated here instead. This does not block.

## C03 — Untouched text: 1.1 of `README.md` relies on StratifiedSpacesAndTameTopology §§7.2–7.3, which is not a roadmap

It is cited in 1.1 (line 75), the Layer 1 Dependencies (line 190), Scope and ownership (line 1143) and the supplier contracts (line 1213). No roadmap of that name is on `main`, in the merge order or in an open pull request, so the Whitney stratifications with Nash strata that 1.1 takes from it have no supplier. In a separate change, cite an owner on `main`, or state that input in 1.1 with a locator.

## N01 — Untouched text: 23 lines of `README.md` give source locators as line numbers of a text extraction

For example "Sai90 lines 3249–3251" in Conventions (line 58), "FSY lines 2773–2779" (line 216) and "AS lines 569–573" (line 1055). A reader holding the published text cannot resolve them, and each has its theorem, equation or printed page beside it. Delete the "<key> lines N" parts.

## Verified sound

Previous review (of this pull request at 53b9c92), finding by finding:

- R01 (normalization without `d = 0`): repaired. Line 172 now reads "for `f` finite and flat of degree `n` over a connected `Y`, with `d = 0`, `f_* f^* = n`; for an open immersion with `d = 0`, `f^*` is restriction", as GYS 3 and GYS 5 state (VER76 lines 1074, 1090); the Checks at lines 180 and 182 carry `d = 0` as well.
- C01 (trace on complexes): repaired. Line 168: "natural in sheaves `F` … and hence in bounded complexes `F` of such sheaves, since … `Rf_! f^* F[2d]` has no cohomology in positive degrees", which is Verdier's passage to (3.1.4) (VER76 lines 1009–1018).
- C02 (existence of the trace): repaired. The route names the construction: restriction to the Cohen–Macaulay locus of fibre dimension `d`, a local finite flat map to an open of `Y^an × ℂ^d`, finite trace then integration, independence, gluing.
- C03 (compact-support input for holomorphic maps): repaired. `D_X` is defined through `a_X^!`, `f^! = D_X f^* D_Y`, and §C6.1 is on the Needs line and in the Dependencies.
- C04 (stack property credited to 1.3): repaired. The route gives the argument (no negative Ext sheaves, so morphisms form a sheaf; objects glue by descent; both conditions are local).
- C05 (lists): repaired. Lines 190, 1108, 1173, 1185, 1270, 1271 added; each read below.
- C06, C07, N01 (untouched text): stand, repeated as C02, C03, N01.
- Its question (paracompactness): answered in the text. `RΓ_c` and `a_X^!` need none; `Rf_!` for non-proper maps is used only between paracompact spaces, as §C6.1 supplies it.

| Statement | Instances tried | Values on one side | Values on the other side | Result / change |
|---|---|---|---|---|
| 1.7 normalization, finite `f`, `d = 0` (line 172) | `f = z²` on `A¹`; `d = 0` and `d = 1` | `d = 0`: fibre length 2 everywhere, `f_*f^*[A¹] = 2[A¹]` | `d = 1`: `Ext^{−2}(f_*f^*F, F) = 0`, pullback `0`; now excluded by "with `d = 0`" | True as stated; matches GYS 3 |
| 1.7 normalization, open immersion, `d = 0` | `j : G_m → A¹`; `d = 0, 1` | `d = 0`: `j^*[A¹] = [G_m]` | `d = 1`: `R²j_!j^*F = 0`, recipe gives `0`; Check line 182 says so | Statement and Check agree |
| 1.7 trace on complexes (line 168) | `F` a sheaf; fibres of dimension `≤ d` | `R^k f_! = 0` for `k > 2d`: `Rf_!f^*F[2d]` in degrees `[−2d, 0]` | top cohomology `R^{2d}f_!f^*F` in degree `0`; truncation gives the map of complexes | Supported, VER76 (3.1.4) |
| 1.7 `H^BM_i = H^{−i}(ω_X) = H^i_c(X)^∨` | `A¹`, `G_m` | `H^*_c(A¹) = ℚ` in degree 2; `H¹_c(G_m) = H²_c(G_m) = ℚ` | `H^BM_2(A¹) = ℚ`; `H^BM_1(G_m) = H^BM_2(G_m) = ℚ` | Agree |
| 1.7 base change, `g` proper | `g : {0} → A¹`, `f = z²`, `d = 0` | `f^*g_*[pt] = 2[0]` (fibre `ℂ[z]/(z²)`, length 2) | `f'` finite flat of degree 2 over a point: `g'_*f'^*[pt] = 2[0]` | Agree; GYS 1 needs proper supports, stated |
| 1.7 composition | `A² → A¹ → pt`, `d = d' = 1` | `f^*g^*(1) = f^*[A¹] = [A²]` | `(g∘f)^*(1) = [A²] ∈ H^BM_4`, shift `2(1+1)` | Agree; GYS 2 |
| 1.7 smooth bullet and Check line 181 | `p : A¹ × Y → Y`, `Y = pt` | `H^BM_{i+2}(A¹) = ℚ` at `i = 0`, else `0` | `H^BM_i(pt) = ℚ` at `i = 0`, else `0` | Agree |
| 1.7 route: `f^an` flat | `w = z²` at `0` | `ℂ[w]_(w) → ℂ[z]_(z)` free of rank 2; completions `ℂ[[w]] → ℂ[[z]]` free on `1, z` | `ℂ{w} → ℂ{z}` free on `1, z`; descent along faithfully flat `ℂ{z} → ℂ[[z]]` valid | Agree |
| 1.7 route: reduction to the Cohen–Macaulay locus | flat `f`, fibres of dimension `≤ d`; `Z` the complement of the locus | `Z` closed, fibres of dimension `≤ d − 1`, so `R^k f_!(F|_Z) = 0` for `k ≥ 2d − 1` | localization sequence: `R^{2d}(f|_U)_! → R^{2d}f_!` is an isomorphism | True; "does not see" is exact |
| 1.6 `a_X^!` exists (line 151) | Hausdorff `X` of dimension `n`, not paracompact | local models closed in opens of `ℂⁿ`: c-dimension `≤ 2n` locally | c-softness is local on locally compact Hausdorff spaces, so `RΓ_c` has dimension `≤ 2n` globally | True without paracompactness |
| 1.6 adjunction sentence | `j : Δ ∖ ({0} ∪ {1/n}) → Δ` | `Rj_!Λ = j_!Λ` constructible here; in general `Rf_!F` is not | `f^!` defined on constructible objects only | True for constructible `F`, `G`; categories unstated: C01 |
| 1.6 stack route | `P, Q` perverse | `H^k RHom(P, Q) = 0` for `k < 0` (support against cosupport) | `U ↦ Hom(P|_U, Q|_U)` is `H⁰` of sections: a sheaf | Supported; BBDJS15 §2.6 (b) |
| 1.6 Check line 162 | points `1 − 1/n` in `Δ` | accumulate only at `1 ∉ Δ`: locally finite | infinitely many support points: not algebraic on `A¹` | True |
| 1.6 Check line 163 | `Δ ∖ {0}`; `Δ ∖ ({0} ∪ {1/n})` | punctured disc: `H⁰ = H¹ = Λ`, stalk `Λ ⊕ Λ[−1]` | `H¹` at `0` infinite-dimensional | True |
| 1.6 Check line 164 | `f = z²`, `Λ_Δ[1]` | Milnor fibre two points, swapped | `pφ = Λ` at `0`, monodromy `−1` | Agrees with 1.4 |
| Headline 10.6 (unchanged, in Lean) | `Δ = conv((1,0),(0,1),(−1,−1))` | `dim H² = 3` | `2!·(3/2) = 3` | Unaffected |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6 | EnhancedDerivedSheaves §§0.1–0.4, E1.4 | yes | yes: derived categories of module sheaves, replacements, tensor, internal Hom, pullback, pushforward | |
| 1.6 | ComplexComparisonPartII §C-1.1 | yes | yes: `ComplexAnalyticSpace`, scheme analytification, Hausdorff comparison for separated schemes | |
| 1.6 | ComplexComparisonPartII §C6.1 | yes | yes: `j_!`, c-soft resolutions, `RΓ_c` on locally compact Hausdorff spaces ("No paracompactness of `X` is inserted"); `Rf_!` for locally proper separated maps between paracompact locally contractible ones | 1.6 restricts its use of `Rf_!` accordingly |
| 1.6 | Tau Ceti `TauCeti.ComplexAnalyticSpace` | yes, `TauCeti/Geometry/ComplexAnalyticSpace/Basic.lean` | yes; no Hausdorff condition, as line 1173 says | |
| 1.7 | ComplexComparisonPartII §C-1.1 | yes | yes: a smooth morphism is locally a projection from a product with an open polydisc | |
| 1.7 | ComplexComparisonPartII §C-1.2 | yes | yes: `completedAnalyticStalkComparison`, isomorphism on completions, flatness | |
| 1.7 (route, as the model of the construction) | EtaleDualityAndPerverseSheaves §0.4 | yes | yes: the étale flat trace with (Var 1)–(Var 4), `d = 0` normalization by rank | named as the parallel construction, not an input |

- Added list lines, each read: line 190 (Dependencies of 1.6, 1.7) matches their Needs lines; line 1108 matches DonaldsonThomasTheoryDictionary's citations (§§1.2–1.4 in its Layer 3, §1.6 in its 3.1 and 3.3 for analytic d-critical loci, §1.7 in its homology of stacks and in its descendents); line 1173 matches the module at the pin; line 1185's added sentences match §C-1.2 and §C6.1; lines 1270–1271 match the sources' own title pages and locators. None states a result, a proof, an instruction or a gap.
- Downstream use: DonaldsonThomasTheoryDictionary's flat pullback `π_M^*` on Borel–Moore homology, 4 clauses: rational Borel–Moore homology → 1.7; flat map with fibres of dimension `≤ d` → 1.7's hypothesis; commutation with proper pushforward → base change bullet; commutation with smooth pullback → smooth bullet.
- Downstream use: DonaldsonThomasTheoryDictionary Layer 3 on analytic d-critical loci, 5 clauses: Hausdorff finite-dimensional analytic spaces → 1.6; perverse sheaves and Verdier duality → 1.6; `pφ_f` with monodromy for holomorphic `f` → 1.6; gluing on open covers → 1.6 stack property; agreement on analytifications → 1.6.
- Source locators checked against the text: 9. BBDJS15 §2.6, p. 17 (lines 723–762). VER76: 3.1.0 and VAR 0–4, p. 128 (lines 924–963); Théorème 3.1.3, p. 129 (line 967); uniqueness proof and the sentence on existence, pp. 129–130 (lines 972–1008); (3.1.4), p. 130 (lines 1009–1018); (3.2.1)–(3.2.2), p. 130 (lines 1020–1032); GYS 0–3, p. 131; GYS 4–5, p. 132 (lines 1086–1093); title page, Astérisque 36–37, pp. 101–151 (lines 5–9).
- Seeded sample: 1.7 lies in the change and was checked in full, with 1.6. The other sampled targets (1.2, 1.5, 2.5, 3.3, 4.1, 5.2, 7.1, 7.5, 8.1, 9.3, 10.2, 10.4, 10.6, 10.9) lie in untouched text the change does not affect.
- Library declaration opened: `TauCeti.ComplexAnalyticSpace` (`TauCeti/Geometry/ComplexAnalyticSpace/Basic.lean`). Cross-roadmap citations resolved: the 7 rows above and the consumer's citations of §§1.2–1.4, 1.6, 1.7.
- Automatic checks: all passed; five inherited gaps (C02). Dependency check output: `depcheck: 43 roadmaps, 156 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/MixedHodgeModulesAndIrregularHodgeTheory/Suggested.lean`: one warning (`declaration uses sorry`), no error. The file is unchanged since the merge base, so no binder or padding question arises.
- Record: 10 layers at the merge base, none removed or retitled; 1.6 and 1.7 are the next free ids after 1.5, placed after 1.5's Checks and before Layer 1's Examples; old lines changed only by sentences appended at the ends of lines 190 and 1185. Nothing outside the pull request's four named folders changed. The description's paragraph on this folder agrees with the head.

Overlap check: read KloostermanMomentsAndPotentialAutomorphy, LefschetzPencilsAndVanishingCycles, EtaleDualityAndPerverseSheaves, and for the added objects ComplexComparisonPartII; nothing shared. Analytically constructible complexes on analytic spaces and rational flat pullback on Borel–Moore homology are stated in no other roadmap, on `main` or open (EtaleDualityAndPerverseSheaves §0.4 owns the étale trace with torsion coefficients; ComplexComparisonPartII §C6.1 the compact-support theory that 1.6 cites). The other open pull request that changes this folder, the marking of core roadmaps, merges cleanly with this one.

Source independence: changed passages only. 7 passages (1.6 construction, route and API; 1.7 theorem, property list, route and the added construction sentence) compared with 2 sources (BBDJS15 §2.6; VER76 §§3.1–3.2), none shared beyond runs of three words; largest share of the README's locators FSY; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the headline targets are Saito's theorems on Hodge modules (1988, 1990), Esnault–Sabbah–Yu's `E₁`-degeneration (2017) and Fresán–Sabbah–Yu's Kloosterman results; the added 1.6 is the setting in which Brav–Bussi–Dupont–Joyce–Szendrői (2015, §2.6) build perverse sheaves of vanishing cycles. Rests on the README's summary and BBDJS15 §2.6 as read.

Scope: mainstream mathematics — the added sections state results of Brav–Bussi–Dupont–Joyce–Szendrői, J. Singul. 11 (2015) (venue from its DOI, 10.5427/jsing.2015.11e; text read from arXiv:1211.3259v4) and Verdier, Astérisque 36–37 (1976), pp. 101–151 (title page read on Numdam); no author is the pull request's; the sections serve DonaldsonThomasTheoryDictionary.

## Not verifiable

- SGA 4 XVIII §2, to which Verdier refers the existence of the trace: not read. The route's reduction was checked by the computation in the table, not against that text.
- The journal pagination of BBDJS15 (J. Singul. 11, 85–151): only the arXiv version was read; the README says it uses the arXiv pagination.

## Source issues

- **Misprint** in VER76 at 3.1.0, p. 128: the source says the coefficient sheaf `F` of the trace is a sheaf on `X`; it should be a sheaf on `Y`, as `f^*F` and (3.1.1) require; affects nothing.

## For the human reviewers

- none
