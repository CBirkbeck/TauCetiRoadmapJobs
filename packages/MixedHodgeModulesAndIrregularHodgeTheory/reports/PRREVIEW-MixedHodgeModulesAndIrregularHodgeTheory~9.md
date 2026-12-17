# Review of MixedHodgeModulesAndIrregularHodgeTheory (pull request #6898 at 53b9c92)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 35 changed lines since `8643c41`. I checked the two added sections, 1.6 and 1.7, against Brav–Bussi–Dupont–Joyce–Szendrői §2.6 and Verdier's *Classe d'homologie associée à un cycle* §§3.1–3.2. I also resolved their supplier citations, recomputed every Check, and confirmed placement, numbering and ownership; untouched text was not re-reviewed. There is one finding: the normalization clause of 1.7 drops the source's hypothesis `d = 0` for finite maps and open immersions, and the section's own last Check shows that the clause is false with `d = 1`. There are seven small corrections (two on untouched text) and one format note (on untouched text), none blocking; nothing is left for a human to decide.

## R01 (P2) — The normalization of 1.7 for finite maps and open immersions holds only with `d = 0`, which the statement drops and the source states

Stated as written, with the theorem's `d` free, the clause is false and cannot be formalised. For finite `f` and `d ≥ 1`, `Rf_! f^*F[2d] = f_*f^*F[2d]` sits in degree `−2d`, so `Hom(f_*f^*F[2d], F) = Ext^{−2d}(f_*f^*F, F) = 0`; the trace and `f^*` vanish, and `f_* f^* = 0 ≠ n`. Take `f : A¹ → A¹`, `z ↦ z²`, with `d = 1` on `[A¹]`. The section's own last Check (line 182) does the same computation for `j : G_m → A¹` and concludes that "for `j` with `d = 1` the recipe gives `0`, not restriction", so as written the Check refutes the clause above it. Verdier states both normalizations with `d = 0`: GYS 3 ("f est fini, d = 0", p. 131, VER76 line 1074) and GYS 5 (open immersion, `K = O_X`, `d = 0`, p. 132, VER76 line 1090). The étale counterpart, EtaleDualityAndPerverseSheaves §0.4, does the same for finite locally free maps.

In the normalization bullet (line 172), write: "for `f` finite and flat of degree `n` over a connected `Y`, with `d = 0`, `f_* f^* = n`; for an open immersion with `d = 0`, `f^*` is restriction".

## C01 — 1.7 constructs the trace for sheaves but applies it to the complex `ω_Y`

The theorem (line 168) asks for `Tr_f : Rf_! f^* F[2d] → F` "natural in sheaves `F`" and then uses "`Tr_f` on `ω_Y`", which is a complex. So the statement does not define the map it uses. Verdier makes the passage to complexes in (3.1.4) (p. 130, VER76 lines 1009–1018). Since the fibres have dimension at most `d`, `Rf_! f^*F[2d]` has no cohomology in positive degrees, so the sheaf trace determines a map of complexes. Would you add "and, by (3.1.4), in bounded complexes of such sheaves" after "natural in sheaves `F` of `ℚ`-vector spaces on `Y^an`"?

## C02 — The route of 1.7 proves that the trace is unique but does not say how it is constructed, and the cited source leaves existence to the reader

The route (line 175) says the trace "is characterized uniquely by" its properties, but an implementer of "Construct the trace" still needs a construction. Verdier proves only uniqueness and leaves existence to a transcription of SGA 4 XVIII (p. 130, VER76 lines 1007–1008). A sentence naming the construction would let an implementer start. Verdier's reference is SGA 4 XVIII §2, and EtaleDualityAndPerverseSheaves §0.4 states the étale trace built there.

## C03 — 1.6 builds `f^!` and Verdier duality for holomorphic maps without citing a compact-support pushforward that applies to them

1.6 (line 151) constructs `f^!` for every holomorphic map, and Verdier duality `D_X`; both are right adjoints of a compact-support pushforward. Its route is to "follow 1.2–1.4", but 1.2 obtains `Rf_!` by factoring `f` through a dense algebraic compactification (EtaleCohomologyFoundations §§G.1–G.2), which a holomorphic map need not have. The input that applies to holomorphic maps is ComplexComparisonPartII §C6.1, which constructs `Rf_!` for locally proper separated maps between paracompact, locally contractible, locally compact Hausdorff spaces, and 1.6's Needs line does not cite it. Add §C6.1 to the Needs line of 1.6, and say in the route that `Rf_!` for holomorphic maps comes from there. Whether its paracompactness hypothesis fits 1.6 is asked below.

## C04 — The route of 1.6 credits the stack property to "the gluing of 1.3", which 1.3 does not state

1.3 (line 104) proves independence of the stratification, the `t`-structure axioms and self-duality, and constructs `pH^j` and `j_!*`. Its route glues truncations over strata by recollement, which is not descent of perverse sheaves along an open cover. So an implementer of the stack property claimed in 1.6 (line 151, and the API bullet at line 155) finds no input at 1.3. Would you replace "with the gluing of 1.3" by the argument itself? Morphisms glue because negative Ext sheaves between perverse objects vanish (1.3's `t`-structure), and objects glue by descent along the cover, constructibility being local.

## C05 — Layer 1's Dependencies, the supplier contracts, the References and the Downstream consumers do not record 1.6 and 1.7

A reader who looks up what 1.6 and 1.7 use, or who uses them, finds nothing in the bookkeeping:

- The Layer 1 Dependencies paragraph (line 190) stops at 1.5.
- "From TauCetiRoadmap.ComplexComparisonPartII" (line 1181) does not list §C-1.2, which the route of 1.7 uses.
- "From Tau Ceti" (line 1162) does not list `TauCeti.ComplexAnalyticSpace` (`TauCeti/Geometry/ComplexAnalyticSpace/Basic.lean`).
- The References (line 1245) lack the two sources the new sections cite. Verdier's *Classe d'homologie associée à un cycle* needs a key other than the existing **Verdier**, which is the Bertini–Sard paper.
- Downstream consumers (line 1102) does not name DonaldsonThomasTheoryDictionary, which cites §§1.2–1.4, 1.6 and 1.7.

Each is one added line in a list the change may extend.

## C06 — Untouched text: five supplier gaps inherited from `main` are still declared

They are `gap:regular-holonomic-stability` (1.5 and 5.1), `gap:holonomic-specializability` (4.2), `gap:rational-complex-local-system-dictionary` (3.1), `gap:normal-semigroup-cohen-macaulay` (10.5) and `gap:toric-rounded-vanishing` (10.7). In a separate change, state each in its supplier as a new section at the end of the layer the gap names, and cite that section. The layers are SpringerResolutionAndCharacteristicCycles Layer 9, ComplexComparisonPartII Layer C6, GroebnerGeometry §G2's layer and AnalyticToricGeometryPartII Layer 0. A statement special to this roadmap would be stated here instead. This does not block.

## C07 — Untouched text: 1.1 relies on StratifiedSpacesAndTameTopology §§7.2–7.3, which is not a roadmap

It is cited in 1.1 (line 75), the Layer 1 Dependencies (line 190), Scope and ownership (line 1142) and the supplier contracts (line 1211). No roadmap of that name is on `main`, in the merge order or in an open pull request, so the Whitney stratifications with Nash strata that 1.1 takes from it have no supplier. In a separate change, cite an owner on `main`, or state that input in 1.1 with a locator.

## N01 — Untouched text: 21 lines give source locators as line numbers of a text extraction

For example "Sai90 lines 3249–3251" in Conventions (line 57), and "FSY lines 2773–2779" and "KS lines 973–989" in later layers. A reader holding the published text cannot resolve them, and each already has its theorem, equation or printed page beside it. Delete the "<key> lines N" parts.

## Questions for the author

- Is 1.6 meant to cover complex analytic spaces that are not paracompact? Its hypotheses are Hausdorff and finite dimension, matching BBDJS's convention (p. 5), and `TauCeti.ComplexAnalyticSpace` imposes neither. ComplexComparisonPartII §C6.1 constructs `Rf_!` only between paracompact spaces. If `f^!` and `D_X` are intended without paracompactness, which section supplies `Rf_!` there? If not, would you add "paracompact" (or "second countable") to the hypotheses on `X`? What stopped me: I did not read a source that settles whether Verdier duality on Hausdorff, locally compact, finite-dimensional spaces needs paracompactness.

## Verified sound

| Statement | Instances tried | Values on one side | Values on the other side | Result / change |
|---|---|---|---|---|
| 1.7 normalization, finite `f` (line 172) | `f = z²` on `A¹`, `d = 0` and `d = 1`, class `[A¹]` | `d = 0`: trace at `0` multiplies by length 2; `f_*f^*[A¹] = 2[A¹]` | `d = 1`: `f_*f^*F[2]` in degree `−2`, `Ext^{−2} = 0`, so `f_*f^* = 0 ≠ 2` | False without `d = 0`: R01 |
| 1.7 normalization, open immersion | `j : G_m → A¹`, `d = 0, 1` | `d = 0`: `j^*[A¹] = [G_m]`, restriction | `d = 1`: `Hom(j_!j^*F[2], F) = 0`, so `j^* = 0` | Line 182 agrees; clause needs `d = 0`: R01 |
| 1.7 `H^BM_i = H^{−i}(ω_X) = H^i_c(X)^∨` | `X = A¹`, `G_m` | `H^*_c(A¹) = ℚ` in degree 2; `H¹_c(G_m) = H²_c(G_m) = ℚ` | `Hom(Ra_!ℚ, ℚ[−i]) = (H^i_c)^∨`: `H^BM_2(A¹) = ℚ`; `H^BM_1(G_m) = H^BM_2(G_m) = ℚ` | Agree; adjunction direction right |
| 1.7 shift `i ↦ i + 2d` | `p : A¹ → pt`, `d = 1` | `f^*ω_Y → ω_X[−2d]` sends `H^{−i}` to `H^{−i−2d}(ω_X)` | `1 ∈ H^BM_0(pt)` goes to `[A¹] ∈ H^BM_2(A¹)` (Check, line 179) | Agree |
| 1.7 composition, shift `2(d + d')` | `A² → A¹ → pt`, `d = d' = 1` | `f^*g^*(1) = f^*[A¹] = [A²]` | `(g∘f)^*(1) = [A²] ∈ H^BM_4`; GYS 2 uses bound `d + d'` | Agree |
| 1.7 base change, `g` proper | `g : {0} → A¹`, `f = z²` | `f^*g_*[pt] = f^*[0] = [Spec ℂ[z]/(z²)] = 2[0]` | `f'` finite flat of degree 2 over a point: `g'_*f'^*[pt] = 2[0]` | Agree; multiplicity from `K = O_X` |
| 1.7 smooth case, Check line 181 | `p : A¹ × Y → Y`, `Y = pt` | `H^BM_{i+2}(A¹×Y) = H^{−i}(Y, Rp_*p^*ω_Y)` via `ω ≅ p^*ω_Y[2]` | `Rp_*p^* = id` (fibre `ℂ`): `H^BM_i(Y)`; at `Y = pt`, `ℚ = ℚ` for `i = 0` | Agree |
| 1.7 route: `f^an` flat | `w ↦ z²` at `0` | algebraic `ℂ[w]_(w) → ℂ[z]_(z)` free of rank 2 | `ℂ{w} → ℂ{z}` free on `1, z` (Weierstrass division); completions free; descent along faithfully flat completion valid | Agree |
| 1.7 trace used on `ω_Y` | `F = ω_Y` | statement: natural in sheaves | used on a complex; Verdier (3.1.4) passes to complexes | C01 |
| 1.7 existence of the trace | Verdier p. 130 | uniqueness proved (fibrewise reduction, finite map to `ℂ^d`) | existence left to SGA 4 XVIII | C02 |
| 1.6 Check line 162 (locally finite strata) | points `1 − 1/n`, `n ≥ 2` | `1/2, 2/3, 3/4, …` accumulate only at `1 ∉ Δ`: locally finite in `Δ` | algebraic constructible on `A¹` is locally constant off a finite set; the sum has infinitely many support points | Check true |
| 1.6 Check line 163, `Δ ∖ {0}` | stalk at `0` | punctured disc: `H⁰ = Λ`, `H¹ = Λ` | stalk `Λ ⊕ Λ[−1]` | Agree |
| 1.6 Check line 163, `Δ ∖ ({0} ∪ {1/n})` | removed compact `K` | `H_1(D_ε ∖ K)`: a loop around each `1/n` plus the outer loop | stalk `H¹ = colim Λ^ℕ` modulo finite support: infinite-dimensional | Check true |
| 1.6 Check line 164 | `f = z²`, `Λ_Δ[1]` | Milnor fibre: two points swapped; `Rψ = Λ²` with swap | `Rφ = Λ²/Λ = Λ`, monodromy `−1`, degree `0` | Agree with 1.4's `t²` Check |
| 1.6 operations and comparison | proper versus non-proper maps | non-proper `Rj_*` fails (above); 1.6 asserts nothing there | `f^*`, `f^!`, `⊗`, `RHom`, proper `Rf_*`, full embedding: BBDJS15 §2.6 (a) and last paragraph, p. 17 | Supported |
| 1.6 stack-property route | contents of 1.3 | 1.3: stratification independence, `t`-structure, `pH^j`, `j_!*`, recollement | route cites "the gluing of 1.3"; no descent statement there | C04 |
| 1.6 `f^!` route | holomorphic map with no compactification | 1.2's `Rf_!` uses a Nagata compactification | §C6.1's `Rf_!`: paracompact spaces; not cited by 1.6 | C03; question |
| Headline 10.6 (unchanged, in Lean) | `Δ = conv((1,0),(0,1),(−1,−1))`; `n = 0` | `dim H² = 3`; `dim H⁰ = 1` | `2!·(3/2) = 3`; `0!·1 = 1` | Unaffected by the change |
| C07 StratifiedSpacesAndTameTopology | `main`, merge order, open pull requests | absent from each | cited at lines 75, 190, 1142, 1211 | Untouched-text correction |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6 | EnhancedDerivedSheaves §0.1 | yes, on `main` | yes: derived category of module sheaves on an essentially small site, with `Dᵇ` | applied to the site of opens of `X` |
| 1.6 | EnhancedDerivedSheaves §§0.2–0.4, E1.4 | yes | yes: replacements, tensor, internal Hom, pullback, pushforward, coefficient change | |
| 1.6 | ComplexComparisonPartII §C-1.1 | yes | yes: `ComplexAnalyticSpace`, scheme analytification, `X^an` Hausdorff for separated `X` | |
| 1.6 | Tau Ceti `TauCeti.ComplexAnalyticSpace` | yes, `TauCeti/Geometry/ComplexAnalyticSpace/Basic.lean` | yes; no Hausdorff axiom, so 1.6's added hypothesis is needed | |
| 1.6 (route, through 1.2) | ComplexComparisonPartII §C6.1 | yes | `Rf_!` only between paracompact spaces; not cited in 1.6 | C03 |
| 1.7 | ComplexComparisonPartII §C-1.1 | yes | yes: a smooth morphism is locally a projection from a product with an open polydisc | |
| 1.7 | ComplexComparisonPartII §C-1.2 | yes | yes: `completedAnalyticStalkComparison`, isomorphism on completions, flatness | |

- Downstream use: DonaldsonThomasTheoryDictionary 11.3's `π_M^*` on Borel–Moore homology, 4 clauses: rational Borel–Moore homology → 1.7 (`H^{−i}(ω)`); flat `X × M → M` with fibres of dimension `dim X`, possibly nonreduced → 1.7's hypothesis (Conventions allow nonreduced varieties); commutation with proper pushforward → 1.7 base change; commutation with smooth pullback on approximations → 1.7 smooth bullet.
- Downstream use: DonaldsonThomasTheoryDictionary Layer 3 on analytic d-critical loci, 5 clauses: Hausdorff finite-dimensional analytic spaces → 1.6 (same hypotheses); rational perverse sheaves and Verdier duality → 1.6; `pφ_f` of holomorphic `f` with monodromy → 1.6; gluing along open covers → 1.6 stack property; agreement with §§1.2–1.4 on analytifications → 1.6.
- Source locators checked against the text: 8. BBDJS15 §2.6, p. 17 (lines 723–762) and its conventions, p. 5 (line 178). VER76: 3.1.0 and VAR 0–4, p. 128 (lines 924–963); Théorème 3.1.3, p. 129 (line 967); (3.1.4), p. 130 (lines 1009–1018); (3.2.1)–(3.2.2), p. 130 (lines 1020–1032); GYS 0–3, p. 131 (lines 1038–1085); GYS 4–5, p. 132 (lines 1086–1093); article pp. 101–151 (lines 21, 1819). Printed pages were read from the page feet. VAR 0–4 sit one page before the cited range "pp. 129–130" (not raised).
- Seeded sample: 1.6 and 1.7 checked in full. The other 13 targets (2.1, 2.2, 2.5, 3.3, 4.3, 5.4, 7.2, 7.3, 7.6, 8.1, 8.5, 9.3, 10.8) lie in untouched text the change does not affect.
- Library declaration opened: `TauCeti.ComplexAnalyticSpace` (`TauCeti/Geometry/ComplexAnalyticSpace/Basic.lean`, line 432 at the pin). Cross-roadmap citations resolved: the 7 rows above, plus EtaleDualityAndPerverseSheaves §0.4, ComplexComparisonPartII §C6.5, and the consumer's citations of §§1.2–1.4, 1.6 and 1.7.
- Automatic checks: all passed, with five inherited gaps (C06). Dependency check output: `depcheck: 40 roadmaps, 161 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/MixedHodgeModulesAndIrregularHodgeTheory/Suggested.lean`: one warning (`declaration uses sorry`, line 155), no error. The file is unchanged since the merge base and no declaration was added, so no binder or padding question arises.
- Record: the README at the merge base has 10 layers, none removed or retitled. 1.6 and 1.7 are the next free ids after 1.5, placed before Layer 1's Examples, and no old text names a §1.6 or §1.7. Only `README.md` changed in the folder, and nothing outside the pull request's named folders changed.
- Earlier review (of another pull request): no findings. Its C01 (the toric Scope bullet) is repaired on `main`; its C02, C03 and N01 stand in untouched text and are repeated here as C06, C07 and N01. The pull-request text contradicts nothing in this folder.

Overlap check: read KloostermanMomentsAndPotentialAutomorphy, LefschetzPencilsAndVanishingCycles and EtaleDualityAndPerverseSheaves, and for the added objects ComplexComparisonPartII and SheafConvolutionOnAbelianVarieties.
- No other roadmap, on `main` or open, owns analytic constructible complexes on complex analytic spaces. SheafConvolutionOnAbelianVarieties requests the Stein case as a gap of ComplexComparisonPartII.
- No other roadmap owns rational flat pullback on Borel–Moore homology. EtaleDualityAndPerverseSheaves §0.4 owns the étale flat trace with torsion coefficients, and ComplexComparisonPartII §C6.5 the smooth topological trace with finite coefficients.
- The owner of 1.6 and 1.7 is this roadmap.
- The other open pull request changing this folder, the core-roadmaps marking, merges cleanly with this one.

Source independence: changed passages only. 6 passages (1.6 construction, route and API; 1.7 theorem, property list and route) were compared with 2 sources (BBDJS15 §2.6; VER76 §§3.1–3.2). The longest shared run is 3 words, "a sheaf is", and nothing is copied or translated. The largest share of the README's locators is FSY's (40 key mentions). No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: the headline targets are Saito's theorems (Sai88, Sai90), Esnault–Sabbah–Yu's `E₁`-degeneration (2017) and Fresán–Sabbah–Yu's classicality criterion (2022). The added 1.6 is the analytic setting in which Brav–Bussi–Dupont–Joyce–Szendrői (2015, §2.6) build perverse sheaves of vanishing cycles on d-critical loci. This rests on the README's summary and on BBDJS15 §2.6 as read.

## Not verifiable

- The scan of VER76 could not be rendered as an image here. Its recognised text is legible at every locator checked.
- SGA 4 XVIII §2, to which Verdier refers the existence of the trace: not read. C02 relies only on Verdier's own sentence (p. 130).
- Whether topological Verdier duality on Hausdorff, locally compact, finite-dimensional spaces needs paracompactness: not settled from a source read here, so it is asked as a question.

## Source issues

- none

## For the human reviewers

- none
