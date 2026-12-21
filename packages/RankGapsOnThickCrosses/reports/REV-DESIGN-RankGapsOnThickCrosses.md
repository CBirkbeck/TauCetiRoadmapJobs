<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40878#issuecomment-7904078408 -->
Review (codex) of 5908d4d

Verdict: needs_changes

**Source independence:** 22 passages compared with 5 sources; no copied expressive passage found. Counting a source once per numbered section's Locator paragraph, OAI26lib has the largest share, 34 of 49 source–section references. Its module organisation and OAI26TCD's contents were read; the roadmap's grouping is independent and its stated dependencies explain the retained order.

**Research link:** OpenAI (2026), OAI26TCD §§3–7, uses twisted sheaves, Frobenius pushes and opposite-charge section estimates in its proposed proof of the Tate conjecture for divisors. OAI26lib's `UniformRankGap/Master.lean` explicitly connects these interfaces to a uniform rank gap. This connection rests on the source texts, not a claim that the manuscript is refereed.

**Scope:** in scope by a maintainers' decision — Decision 1 (“Roadmaps whose headline targets and central notions…”): the OpenAI formal collection carries boards, cochain charges, regular alphabets, thresholds and reservoirs, meeting the covered publication, personal-mathematics and fit tests. The subject is algebraic geometry; source headers identify a preprint and formal repository, not a refereed venue. Native scheme, line-bundle and coherent-cohomology carriers provide the lower interface.

1. **F01** (P1) The chosen point system makes finite direct images and radicial root uniqueness false.

   The cochain construction cannot support §§2.5 and 2.8 with the point system of §0.3, line 205. Let `k = F₃(t)^sep`, let `k′ = k(t^(1/3))`, and let `f : Spec k′ → Spec k`. Both fields are separably closed; `f` is finite flat, surjective and radicial of degree 3. The point `p : Spec k → Spec k` has no lift to `Spec k′` with the same field. Consequently the stalk formula of §0.2, lines 173–175, gives an empty product, hence 0 for the constant abelian sheaf `ℤ`, whereas the actual direct-image stalk is `ℤ`. StacksEtale 03QP uses **algebraically** closed fields, as Definition 03PO specifies (extraction lines 1576–1578 and 3829–3850). Mathlib's `pointSmallEtale`, `Mathlib/AlgebraicGeometry/Sites/EtalePoint.lean:64`, does allow separably closed fields, but its same-field lifting lemma at line 37 assumes an étale morphism. Our `f` is not étale.

   This also directly refutes the cochain claims, rather than only their proof. The étale topos of `Spec k` is the topos of sets. Write `P = P(Spec k)`. Then `C⁰ = k^P` and `C¹ = k^(P×P)`. Choose the unit `u` equal to `−1` at `p` and 1 elsewhere. The index map from `P(Spec k′)` misses `p`, so `f^*u = 1`, while `L = ∂u` satisfies `L² = 1`, `f^*L = 1` and `L ≠ 1`. This contradicts §2.8(L2), lines 986–989. Likewise a nonzero vector supported at `p` is killed by every map `v ↦ F·f^*v`, contradicting the bijection required by §2.5, lines 843–845, for a positive-rank direct image.

   Use a point system with the required lifting property, for example all algebraically closed geometric points, and update the point-system comparison separately: `GeometricPoint.ofPoint` uses a separable closure and is then not literally a member of that indexing set. Prove the finite-fibre and radicial lifting properties for the chosen system before using them on cochains. This retains arbitrary schemes and repairs the displayed purely inseparable example; restricting the schemes to perfect fields would not repair the promised general library.

2. **F02** (P1) The cartesian thickening map has rank `r²`, not `r`.

   The second API assertion of §1.3, line 637, loses the normal-direction multiplicity, and contradicts §7.2(i). The preceding line identifies `T_n : D_{rn} → D_n` as a base change of a finite flat map of rank `r²`, so its rank is `r²`. Locally, in characteristic 2 over a perfect field, take `D = V(u)` in a smooth surface with coordinates `u,v`. For `n = 1`, Frobenius induces `k[v] → k[u,v]/(u²)`, with `v ↦ v²`. The target is free with basis `1,u,v,uv`: the rank is 4, not 2. The reduced map `D → D` is a different map and has rank 2.

   Replace `r` by `r²` in this API assertion and retain the distinction between the reduced restriction and the full cartesian inverse image. OAI26lib, `SurfaceFlags/Board.lean`, `Tilt.onD` and `Tilt.totalD` (extraction lines 64–89), and `UniformRankGap/TiltPush.lean`, `rank_tcPush` and `tcD_push` (lines 28–40), make this distinction. The local computation above is a useful Check for the repaired statement.

3. **F03** (P1) Readiness is not monotone for an arbitrary ample line bundle.

   Section 2.6, lines 881–882, would let an implementer propagate global generation through tensoring with a line bundle that need not be globally generated. On a smooth projective elliptic curve over an algebraically closed field, let `L = O(P)` for a point `P` and let `A = O`. Then `L` is ample and `A` is ready at 0. But `h⁰(L) = 1`, and its unique section up to scalar vanishes at `P`; the evaluation at `P` has rank 0 instead of 1. Thus `A` is not ready at 1.

   Require `L` to be globally generated for this monotonicity clause, or state propagation only by powers known to be globally generated. Keep the eventual readiness theorem for arbitrary ample `L`; it is a different assertion and is supported by §0.4(b). OAI26lib `Gerbes/ClassFrame.lean`, `TC.Ready` and `eventually_ready` (lines 23–31), does not state the unconditional monotonicity claimed here.

4. **F04** (P2) Contractivity is preserved by positive iterates, not by the zeroth iterate.

   The iterate clause in §1.3, lines 638–639, and the Frobenius clause in §1.4(i), lines 663–675, include exponent 0 but assert contractivity. At a smooth closed point with local parameters `u,v`, the zeroth iterate is the identity and sends `u` to `u ∉ (u,v)²`. This agrees with the roadmap's own negative control in §1.3, line 647. The expression `F_{p^e}` in the linearity criterion also cannot mean a field when `e = 0`.

   Keep the assertion that the zeroth iterate is a tilt of scale 1, but require a positive iterate in the contractivity assertion. State §1.4(i)'s contractivity and finite-field linearity criterion for `e ≥ 1`, with the identity case separately if desired. The source explicitly requires `2 ≤ p^n` for `Tilt.contractive_of_eq`: OAI26lib `SurfaceFlags/Frobenius.lean`, line 99; `high_tilt` uses positivity at lines 171–174.

5. **F05** (P2) The infinite marking family need not descend to one finite field.

   The assertion that the entire panel has a finite-field model in §1.4(ii), line 669, and the descent argument at lines 676–678 are stronger than finite presentation supplies. A flag includes marks indexed by every natural number (§1.1, line 546), while the split condition constrains only the first `d` (§1.2, line 580). Over `F̄_p`, start with the conic panel defined over a finite field and, for `i ≥ d`, choose constant marks `a_i` of unbounded degrees over `F_p`. These are legitimate sections because `H_x = H`. No finite field contains all the `a_i`, so the entire flag cannot descend to a single finite subfield.

   Descend the surface, line bundles, three defining sections, the finitely many marks with `i < d`, and the `2d` marked sections needed to construct the tilt. Say that the Frobenius comes from a model of this finite data, rather than a model of the whole panel. Leave the unused infinite family untouched. This proves the intended board-existence statement even for the example above. The source `high_point` ranges over the finite type `BFlag.Mark d`, and `high_tilt` uses that finite family: OAI26lib `SurfaceFlags/Frobenius.lean`, lines 116–140.

6. **F06** (P2) Only balanced looms have the asserted bound on the surface.

   The route in §4.2, lines 1322–1324, gives a common bound to **all** looms in a finite set. This is false because having a bound includes neutrality (§2.6, line 874). A one-position plain loom of weight 1 has charge `g`, not 1. Such a nonneutral example is permitted even for a level with a finite alphabet: choose a torsion twisted line `S` with `S|_D = 1` and `curv S = g ≠ 1`, put `c = S^q/(Q^*S)`, and take `G_z = S^z`. These satisfy the level relations and have finite range. One can choose `S` with a nontrivial root-of-unity value on a degree-one Godement coordinate off `D`, and value 1 on the coordinates over `D`; its curvature on the corresponding diagonal triple is the inverse root of unity. The plain one-letter loom is `S`, so it has no bound whatever integer is chosen.

   In that proof step, take a common bound only for the balanced, hence neutral, looms; take the separate shore bounds for the letters. Describe general rows as restrictions of members of a batch, and reserve the surface bound for its balanced looms. Make the same distinction in the headline at lines 28–29, the Layer 4 opening at lines 1283–1284, and the example at lines 1347–1349: a row of `n²` positive letters has weight `n²`, whereas balance requires weight 0. OAI26lib `UniformRankGap/Approx.lean`, `Batch` (lines 247–251) and `Approx` (lines 325–336), retains exactly this distinction. Section 4.1 already states the correct batch formulation.

7. **F07** (P1) The summary's rank-one threshold is vacuous under the roadmap's definition of boundedness.

   The headline at lines 23–27 and Layer 5 opening at lines 1357–1358 bound each charged bundle individually. By §2.6, a bounded class is neutral. A positive-rank bundle that is both neutral and of charge `g` has `g = 1`, by cancelling its invertible descent matrix in the two charge equations. Rank 0 does not rescue the statement: its space of sections is zero, contrary to the nonzero-section hypothesis. Thus the headline forces the desired generic line before any threshold or thickening is used.

   State the actual theorem of §5.1: bound the neutral product `A ⊗ B`, bound the restrictions to `D` of the neutral bundles `E,F` on `dD`, require `E ⊗ F = (A ⊗ B)|_{dD}`, and require nonzero sections of `E,F`. Keep its integral, proper, pure Cohen–Macaulay and nonzerodivisor hypotheses. That formulation allows nontrivial opposite charges and is what OAI26lib `BrauerRestriction/RankOne.lean`, `Slab.Threshold` and `Slab.RankOne` (lines 34–58), states. The repair belongs in the summary and Layer 5 introduction, not in the correctly formulated §5.1.

8. **F08** (P2) The ahead condition uses normalised dimensions outside their defined domain.

   Section 6.3, lines 1540–1541, defines `nh^i` and `nχ` only for positive rank. Section 7.1, lines 1628–1639, allows empty finite index sets and applies those functions without a rank hypothesis. Take all indices empty. The resulting zero bundles are bounded for every bound and satisfy the charged-data vanishing condition, but the slot terms and the nonempty pair-warp graph terms require `0/0`, which this README has not defined. The same issue affects the unrestricted definition of a vacuum base in §6.3.

   Choose and state the domain explicitly. To retain the source's full generality, define the normalisations using its total real division convention, with value 0 at rank 0, and separately retain positive rank wherever the later gap needs it. Alternatively, state positive-rank prerequisites on the comparison predicates and explain the separate zero case. OAI26lib `ThickenedCross/GapData.lean`, `nh` and `neuler` (lines 39–45), uses total real division; its `Ahead` definition at lines 72–80 does not silently assume that division is partial. With that convention the witness above evaluates to `0 ≤ 0`, rather than an undefined expression.

9. **F09** (P2) The absolute-Frobenius rank Checks need a perfect ground field.

   The Checks in §0.4, lines 328–331, and §0.8, lines 451–454, omit the perfectness required by §0.8(e). Take `k = F₂(s)`. The absolute Frobenius of `A¹_k` has rank `[k:k²]·2 = 4`, not 2: `1,s,t,st` form a basis over `k²[t²]`. At the origin, the quotient `k[t]/(t²)` carries the Frobenius-twisted scalar action and has dimension 4 over the target residue field. On `P¹_k`, `F_*O(1)` likewise has rank 4, so it cannot be `O ⊕ O`.

   Specify a perfect field in these absolute-Frobenius computations, and say that the fibre formula uses the scalar action induced by Frobenius. The same qualification should accompany the abbreviated curve-rank sentence in §1.3, line 651. Then the displayed ranks are 2 on the curve and 4 on the surface, as the source `absTilt` under `[PerfectField k]` and §0.8(e) require. No change to the general line-bundle or inverse-image identities is needed.

10. **F10** (P2) The projective-plane example has a nonzero Brauer group over some allowed fields.

   The explanation in Layer 5, lines 1443–1446, asserts `Br(P²) = 0` with no condition on the ground field. For a positive-characteristic example, take `k = F₃((t))`. The quaternion algebra `(2,t)` is nonsplit: `k(√2)/k` is the unramified quadratic extension, its norms have even valuation, and `v(t) = 1`. Its class remains nonzero after pullback to `P²_k`, because evaluation at a `k`-rational point is a left inverse to pullback from `k`. Thus `Br(P²_k)` contains an element of order 2, rather than being zero.

   Add “over an algebraically closed field” to this example's Brauer-vanishing assertion. This repairs the example without narrowing the threshold theorem, which correctly allows arbitrary fields. A split smooth conic exists over the displayed field, so the conic qualification does not remove the counterexample.

11. **F11** (P2) The scope assigns ownership to continuations that are not established roadmaps.

   The exclusions at lines 1772–1780 assign the gap, root-of-unity readout and cochain Gabber theorem to `RankGapsOnThickCrossesPartII` and `TwistedBundlesAndHermitianPencils`/`PartIV`; lines 1721–1733 describe six continuations as existing consumers and even say they already cite this text. None of those six names identifies a roadmap in the supplied main checkout, merge order, open-roadmap heads or board-package inventory. The declared suppliers, in contrast, all resolve. A reader cannot follow the asserted ownership or those claimed citations.

   Mark these as planned continuations, with the displayed subjects outside this roadmap's scope, and describe the listed inputs as their intended inputs. In particular distinguish the still-unprovided gap/detection interfaces and positive-rank existence theorem from the results actually supplied here. Keep the author's proposed names and exclusions. Apply the same qualification to the summary and `plan.json` consumers; no new dependency should be invented.

**Summary.** Changes are needed: eleven findings identify false cochain and rank assertions, missing hypotheses, a vacuous headline, and unsupported ownership claims. The most consequential issue is that separably closed geometric points do not supply the same-field lifts needed by the direct-image and root-uniqueness constructions. Both dependency checks pass; there is one small correction and no format notes.

All README locations below refer to `packages/RankGapsOnThickCrosses/design/README.md`. The corresponding statements and summary in `packages/RankGapsOnThickCrosses/design/plan.json` should receive the same mathematical corrections. No previous review or maintainer notes were supplied.

## C01 — The vacuum bundle and the weight-zero member of the charged family need distinct notation.

In §7.1, lines 1628–1644, `E₀` denotes both the separate vacuum bundle of index `ι₀` and the member at `i = 0` of the charged family of index `ι`. In the pair-warp Check these are different objects: the left tensor is two vacuum factors, while the right tensor uses the charged member at 0 and the charged member at `i`. Write the vacuum as `V`, as §6.3 already does. OAI26lib `ThickenedCross/GapData.lean`, `Ahead` (lines 72–80), distinguishes the separate argument `E₀` from the function `E` applied to 0.

## Verified sound

The complete README and all 37 targets of the plan were read, including routes, examples and Needs paragraphs. Fifteen seeded sections and seven additional passages were compared with source text. The counterexamples above are defects of this design's wording or choices, not reported errors in the sources. The following tables record finite checks and source comparisons; a successful instance is evidence for its stated scope, not a proof of a universal theorem.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.2–0.3 finite stalks and point system | `Spec k′ → Spec k`, `k = F₃(t)^sep`, `[k′:k] = 3` | same-field lifts of identity: 0; actual constant-`ℤ` direct-image stalk: `ℤ`; claimed empty direct sum: 0 | fails | R01 |
| 0.4 ample regularity and its CM comparison | `O(−1)` on `P¹`, `b = 0,−1` | `H¹(O(−1)) = 0`; `dim H¹(O(−2)) = 1`; CM regularity 1 gives unshifted regularity 0 | agrees; the two notions are not identical | none to this comparison |
| 0.4 Frobenius Check | `k = F₂(s)`, `F_*O(1)` | actual rank `2·[k:k²] = 4`; asserted rank 2 | fails | R09 |
| 0.5 negative vanishing | `P²`, `M = O`, `b = −2`, `C = 3` | cutoff `−(b+C) = −1`; `h⁰(O(−1)) = h¹(O(−1)) = 0`; excluded top group `h²(O(−3)) = 1` | agrees, including strict degree cutoff | none |
| 0.9 top cohomology and Euler direction | `O(−2) → O` on `P¹`, rank ratio 1 | top inequality `0 ≤ 1`; Euler inequality `−1 ≤ 1`; difference 2 equals cokernel length 2 | agrees | none |
| 1.1 flags | coordinates on `P²`; repeated triple `(x,y,y)` | coordinates have 0 common projective zeros; repeated triple vanishes at `(0:0:1)`; `D_0 = V(1) = ∅`, `D_2 = V(x²)` | definition separates the examples | none |
| 1.3 tilts and thickening rank | characteristic 2, normal parameter `u`, tangent parameter `v` | full thickening rank `# {1,u,v,uv} = 4`; claimed `r = 2`; ambient rank `r² = 4` | fails in exactly the rank clause | R02 |
| 1.4 positive versus zero iterate | local ring of a smooth surface | `F⁰(u) mod m² = u ≠ 0`; `F(u) mod m² = u^p = 0` | zeroth iterate not contractive | R04 |
| 1.4 finite-field descent of marks | unused marks `a_i` of unbounded finite-field degree | degrees of data from `F_(p^N)` are bounded by `N`; chosen degrees exceed every `N` | full-panel descent fails; finite required data still descends | R05 |
| 2.2 curvature convention | Čech values `L₀₁ = 2`, `L₁₂ = 3`, `L₀₂ = 5` over `Q` | `curv L = 5/6`; `∂L = 6/5`; product 1; for `u = (1,2,6)`, `∂u = (2,3,6)` has curvature 1 | inverse convention agrees | none |
| 2.5 direct image | split two-point cover and a rank-1 neutral bundle | direct image rank `1+1 = 2 = 2·1`; sections `k⊕k` on both descriptions | agrees for split cover; general construction blocked by R01 | R01 |
| 2.6 readiness | elliptic curve, `L = O(P)`, `A = O` | evaluation rank at `P`: 1 for `t = 0`, 0 for `t = 1`; target fibre rank 1 in both | fails | R03 |
| 2.7 bridge headline, neutral case | separably closed field, `n` prime to characteristic, `g = 1` | `H²(k,μ_n) = 0`; gerbe is `Bμ_n`; weight `a` acts by `ζ ↦ ζ^a`; weight 0 has character 1 | agrees with neutralisation and band convention | retain full bridge, repair its cochain infrastructure |
| 2.8 root lifting and levels | dual numbers, characteristic not 2; separately the radicial field example of R01 | `(1+ε/2)² = 1+ε`; on the field example `L² = 1`, `f^*L = 1`, but `L(p,q) = −1 ≠ 1`; for `N = 1`, `(g,c) = (1,1)` | nilpotent Check passes; asserted general uniqueness fails | R01 |
| 2.9 warps and looms | full warp, `q = 2` | weights `(2,−1,−1)` give `4−1−1 = 2`; `(1,−1,−1)` give `2−1−1 = 0`; balanced charge `g⁰ = 1` | agrees | none |
| 4.1 regularisation condition | `n = 2`, four plain positions | row weights `(1,1,−1,−1)` sum to 0, `(1,1,1,1)` sum to 4; charges `1` and `g′⁴` respectively | batch condition distinguishes the rows | preserve §4.1 |
| 4.2 regular alphabets headline and route | torsion `S` of nontrivial curvature; numerical `q = 2,x = 3,c = 0` | plain one-letter loom has charge `g ≠ 1`, so no surface bound; `1+12·12² = 1729 > 1728`; `1+12·13² = 2029 ≤ 2197` | quantifier Check passes, neutrality overclaim fails | R06 |
| 5.1 threshold headline | positive-rank bundle simultaneously neutral and charged | cancelling the invertible cocycle matrix gives `g = 1`; rank-0 alternative has `h⁰ = 0` | summary is vacuous | R07 |
| 5.1 local rank-one factorisation | matrix `[[2,6],[1,3]]` over `Q` | determinant `6−6 = 0`; column `(1,1/2)` times row `(2,6)` is the same matrix; rank 1 | agrees with the generic-point step | none |
| 5.2 barrier | `g = 1`, `A = A′ = O` | each `H⁰(D_n,O)` contains 1 for every `n ≥ 1`; both counts are at least 1, not 0 | confirms necessity of “without generic line” | none |
| Layer 5 Brauer example | `k = F₃((t))`, quaternion `(2,t)` | norm valuations from `F₉((t))` are even; `v(t) = 1`; class has order 2, not 0, and survives pullback to `P²_k` | fails | R10 |
| 6.1 evaluation and reservoirs | `O(1)` on `P¹` | `dim H⁰ = 2`, fibre rank 1, so fibre evaluation cannot have a left inverse; `Hom(O(1),O) = 0` but `Hom_k(k²,k)` has dimension 2 | agrees: neither split evaluation nor evaluation-completeness for `O` | none |
| 6.2 split evaluation and supply scaling | source's Frobenius contraction and rank scaling, `q = 2,m = 1` | contraction sends `m` into `m²`; rank denominator factor `q^(2m) = 4`; `ρ = 1/4` gives `ρ·(4R) = R` | scale and positive-density direction agree; no finite computation proves eventuality | none |
| 6.3 normalisation | positive rank `V` and `V⊕V`; zero bundle | `2h/(2r) = h/r` for `r > 0`; zero case is `0/0`, excluded by README definition | positive-rank Check passes | R08 for later use |
| 7.1 ahead | empty index sets; pair warp | every section count is 0, but its normalisation is outside the stated domain; pair signs `1−1 = 0` | domain gap; distinct vacuum and charged factors | R08, C01 |
| 7.2 Euler and graph comparisons | `P²`, line `D`, `n = 2`; conic `D`, `n = 2`, `A=A′=O,t=0` | line: `χ(O_(2D)) = χ(O_D)+χ(O_D(−1)) = 1+0 = 1`; conic: `h¹(O_(2D)) = h²(O(−4)) = χ(O(−4)) = 3` | signs and shift agree | retain; use corrected thickening rank |

The 15 seeded source checks are as follows. Pages below are printed pages where the README supplies one. OAI26lib locators are file/declaration locators at the manifest's commit, not page numbers. Its extraction line numbers disambiguate the evidence in this report only.

| target | source locations read | hypothesis/conclusion comparison |
|---|---|---|
| 0.4 | Nit05 Lemma 2.1, p. 10; OAI26lib `CoherentSheaves/BoundExists`, `BoundTensor`, `BoundPull`, `BoundPush`, `IterBound`, `NilBound`; `Gerbes/ClassFrame` | Nitsure gives the stated projective-space shift. The formal-source tensor rule distinguishes locally free and coherent factors. General proper/noetherian-base claims have their own route in this design; R09 concerns the Check, not the regularity shift. |
| 0.5 | OAI26lib `CoherentSheaves/Negative.lean`, `CMPure.negative`, `CMPure.negative_bound`, lines 67–94 | Pure CM dimension and the strict inequality on cohomological degree are present. The dual-only formulation follows by the stated tensor rule and CM duality; no Gorenstein hypothesis was substituted. |
| 0.9 | OAI26lib `CoherentSheaves/SubframeEuler.lean`, lines 30–71; `CutEuler.lean`, `Sub.bot_euler`; `Gerbes/ClassFrame.lean`, `Subframe.h_top`, `Subframe.euler_le` | Source uses projective vector bundles and a positive top degree. The README's coherent/proper extension has an explicit supported-cokernel route from Grothendieck vanishing. In dimension 0 a generic isomorphism on an irreducible proper zero-dimensional scheme is already an isomorphism. |
| 1.1 | OAI26lib `SurfaceFlags/Basic.lean`, `BFlag`, lines 44–57, `BFlag.pull`; `SurfaceFlags/Spec.lean`, `BFlag.D`, `K`, `generatesD`, lines 26–46 | Intrinsic sections replace source raw sections with normalised frames. The no-common-zero condition and all-natural-number marking family were checked. The latter matters in R05. |
| 1.3 | OAI26lib `SurfaceFlags/Board.lean`, `Panel.Tilt`, `Tilt.onD`, `Tilt.totalD`, `Board` | Ambient rank is the square of the scale. The full inverse-image thickening does not acquire the reduced curve's rank: R02. |
| 2.2 | OAI26lib `Gerbes/Gerb.lean`, `TL`, `TL.curv`, `IsGerb`, `Gerb`, lines 33–74; `Gerbes/GenericLine.lean`, lines 22–30 | Curvature is the inverse coboundary; local-curvature quantification includes pullbacks. Generic lines are localised at the generic point. |
| 2.5 | OAI26lib `Gerbes/ClassDirect.lean`, `Hom.TCFinite`, `TC.Direct`, `Hom.tcPush`, lines 28–39; `Gerbes/ClassPush.lean`, lines 58–102; `UniformRankGap/TiltPush.lean` | Source supplies a direct-image specification under its étale integral-base-change infrastructure. The README's replacement point system does not establish that infrastructure on cochains: R01. Rank multiplication and split-cover Check otherwise match. |
| 2.8 | OAI26lib `Gerbes/LiftRoot.lean`, lines 27–79, `LiftGerb.lean`; `UniformRankGap/Level.lean`, lines 27–34, `LevelPush.lean`, lines 49–67; OAI26TCD Definitions 3.2–3.4, p. 19, §3.5.1, p. 22 | Prime-to-characteristic torsion, triviality along the divisor and Frobenius-band relation match. The source's cochain lifting assumptions cannot be replaced by the false same-field claim: R01. The paper's two-curve presentation is explicitly a counterpart, not an identical theorem. |
| 2.9 | OAI26lib `ThickenedCross/Warp.lean`, lines 26–36; `Warps.lean`, pair/full definitions; `UniformRankGap/Approx.lean`, `loom`, `neutral_loom`, `Batch` | A plain position is required; the weighted balance equation, compensating power of `c`, and bound restricted to balanced looms agree. |
| 4.1 | OAI26lib `UniformRankGap/Approx.lean`, `Approx`, lines 325–336; `UniformRankGap/Master.lean`, row and pushed-bundle definitions | Quantifiers place the alphabet before the eventual push exponent. The conclusion is a batch with row weight equal to the sum of letter weights. |
| 4.2 | OAI26lib `UniformRankGap/Approx.lean`, `finite_pool`, `eventually_approx`; `UniformRankGap/Master.lean`; `HermitianEndpoint/Frob.lean`, `frobD`, lines 73–77; OAI26TCD Lemma 5.3, p. 26, and Lemmas 4.2–4.4, pp. 23–24 | Exact batch approximation is in the formal source. The paper uses its different cross and approximate-comparison formulation, correctly called a counterpart. R06 corrects the narrative and finite-pool route. |
| 5.2 | OAI26lib `UniformRankGap/Barrier.lean`, lines 40–44 and proof at line 80; OAI26TCD Lemma 5.5, p. 28 | Product bound, shore bounds and absence of a generic line are essential. The stated barrier has these hypotheses; the vacuous summary is separate (R07). |
| 6.1 | OAI26lib `UniformRankGap/Reservoir.lean`, lines 35–40; `EvalComplete.lean`, lines 29–32; `EvalEventual.lean`, `EvalSplit`, lines 35–37 | Surjectivity onto maps between global-section spaces differs from a fibrewise split evaluation; the README's `O(1)` Check detects that distinction. |
| 6.2 | OAI26lib `UniformRankGap/EvalEventual.lean`, `VB.eventually_evalSplit`, lines 122–128; `EvalComplete.lean`, `of_probes`, `fwd_of_probes`; `Supply.lean`, lines 125–127; OAI26TCD Lemma 5.4, p. 27 | Algebraic closedness in eventual splitting and supply is retained. The source does not require the contracting endomorphism itself to be over the field. The independent parameters and order of eventual quantifiers match. |
| 7.2 | OAI26lib `UniformRankGap/TiltPush`, `ShoreEuler`, `Shift`, `MotionCompare`; `Gerbes/ClassFrame`; `CoherentSheaves/SubframeEuler`, `CutEuler`; OAI26TCD Lemma 5.3(ii), p. 26 | Rank scale is `r²`; Euler preservation requires a map over `k`; subframe/top-cohomology direction is as in the table. `Shift` requires the large-`n` bound and `b ≤ t`; the README retains both. |

Additional source comparisons covered §§0.2, 0.3, 1.4, 2.1, 2.6, 2.7 and 5.1. In particular LIE08 Definitions 2.2.1.6 and 3.1.1.1, Proposition 3.1.1.2, Lemma 3.1.1.12, the proof of 3.1.3.5 and Proposition 4.1.1.1 were read in the recorded arXiv v4 text. They support inertia weights, cocyclic presentations, the indicated change of band, and the finite-flat direct-image construction. They do not make a separably closed field algebraically closed. No locator was explicitly marked unverified by the author. All five cited works are already in the manifest; fetching further files of OAI26lib required no new source key.

The four headline theorems are the bridge (§2.7), uniform regularity (§0.4), rank-one threshold (§5.1), and regular alphabets (§4.2). The final two summaries require R07 and R06. This is a design, with no `Suggested.lean` among its files. Consequently there are zero sorried declarations to probe, zero Lean definitions with missing binders to inspect, and no import, padding, `sorry`-data or `set_option` defect to report. Elaboration: **not available (this lane does not elaborate)**. No passing elaboration is claimed. At the package stage, the regularity headline can be expressed using the existing scheme/module/ample-line-bundle carriers and explicit vanishing predicates; the cochain, level and board headlines require the actual new constructions, not placeholder predicates.

Downstream use: the bridge of Summary and §2.7, 6 clauses: scheme/site and `μ_n` with invertible `n` → §0.3, §2.7 and SchemeAndStackFoundations §§2.1, 2.11; cocycle/curvature and torsion representative → §§2.1–2.2, 2.7; banded gerbe and classification → AlgebraicModuliForArithmeticGeometry §§4.1–4.3, 4.20; weight convention and locally free modules → HeightsRationalPointsAndObstructions §2.6a and §2.7; neutral descent and matrices → §2.3; generic Brauer triviality → §2.7's generic-field comparison. Its finite direct-image compatibility additionally passes through §2.5 and is blocked by R01.

Downstream use: the threshold and barrier of §§5.1–5.2, 7 clauses: pure CM proper integral scheme and ample line bundle → §5.1 and §0.5; nonzerodivisor divisor and thickening → §0.6; opposite charges → §2.3; bound on the neutral product → §§2.6, 0.4; neutral models on the thickening with bounded shore restrictions and matching tensor → §5.1; nonzero sections and threshold inequality → §5.1; eventual vanishing under no generic line → §5.2. Every clause is provided in the body; R07 restores those clauses to the headline, while R01 repairs the underlying cochain operations.

Downstream use: regular alphabets and comparisons intended for the gap, 7 clauses: board and scale → §§1.2–1.4; level and torsion transport → §2.8; arbitrary finite-range weighted alphabet → §4.1; `n₀` independent of the alphabet followed by its push exponent → §4.2; rows as restrictions of a weighted batch → §§2.9, 4.1; balanced-product bounds and shore bounds → §§2.9, 3.3, 4.2; slot/graph comparison on defined normalisations → §§6.3, 7.1–7.2. R01, R06 and R08 respectively affect transport, the asserted bound, and the comparison domain. The gap itself is expressly excluded; R11 concerns the status of its proposed continuation.

The supplier audit used the sections on main, not the open revisions of established roadmaps. Each location below is in `TauCetiRoadmap/<supplier>/README.md`. All listed sections exist. “Yes” means the section supplies the input attributed to it, not that it proves this roadmap's extension.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | SchemeAndStackFoundations §0.4 | line 362 | yes | Quasi-coherent direct images; additional finite-flat duality is a target here. |
| 0.2 | SchemeAndStackFoundations §2.1 | line 4650 | yes | Site pullback and higher direct images. |
| 0.2 | SchemeAndStackFoundations §2.11 | line 5389 | yes | Exact finite pushforward and integral base change. R01 is the added stalk convention. |
| 0.2 | EtaleCohomologyFoundations §F.0.4 | line 423 | yes | Topological invariance, via SchemeAndStackFoundations §0.23a. |
| 0.3 | SchemeAndStackFoundations §2.1 | line 4650 | yes | Sheaf and site machinery. |
| 0.3 | SchemeAndStackFoundations §2.5 | line 4827 | yes | Topological Godement model and cohomology; the étale model is explicitly new here. |
| 0.4 | SchemeAndStackFoundations §2.6 | line 4913 | yes | Coherent cohomology and Serre vanishing. |
| 0.4 | AlgebraicModuliForArithmeticGeometry §1.5 | line 551 | yes | CM regularity on projective space; general ample regularity is distinguished. |
| 0.5 | SchemeAndStackFoundations §2.20 | line 6064; CM duality at 6140 | yes | Proper pure CM duality, not only the smooth/Gorenstein case. |
| 0.6 | SchemeAndStackFoundations §2.6 | line 4913 | yes | Coherent cohomology used with the cited native divisor sequence. |
| 0.7 | SchemeAndStackFoundations §0.23 | line 2046 | yes | Universal-homeomorphism framework; radicial diagonal input is native. |
| 0.8 | SchemeAndStackFoundations §0.29 | line 2458 | yes | Absolute/relative Frobenius and smooth relative rank. |
| 0.9 | SchemeAndStackFoundations §2.5 | line 4827 | yes | Grothendieck vanishing. |
| 0.9 | SchemeAndStackFoundations §3.3 | line 6861 | yes | Curve cohomology, degrees and Euler characteristics. |
| 0.10 | HeightsRationalPointsAndObstructions §2.6a | line 1018 | yes | Twisted modules and finite-flat pushforward. The cochain comparison remains local work. |
| 0.10 | AlgebraicModuliForArithmeticGeometry §4.1 | line 1672 | yes | Gerbes and relative locality. |
| 0.10 | AlgebraicModuliForArithmeticGeometry §4.2 | line 1746 | yes | Bands and compatible equivalences. |
| 1.4 | SchemeAndStackFoundations §0.9 | line 767 | yes, for finite data | It does not assert descent of infinitely many marks: R05. |
| 1.4 | SchemeAndStackFoundations §0.29 | line 2458 | yes | Frobenius; contractivity is supplied here with the correction R04. |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.1 | line 1672 | yes | Gerbe carrier. |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.2 | line 1746 | yes | Band conventions. |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.3 | line 1873 | yes | Neutralisation and its reference to the general classification. |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.20 | line 6952 | yes | Derived `H²` classification on arbitrary sites. |
| 2.7 | HeightsRationalPointsAndObstructions §2.6a | line 1018 | yes | Weight convention and twisted-module carrier. |
| 2.7 | SchemeAndStackFoundations §2.3 | line 4762 | yes | Torsors and `H¹`. |
| 2.8 | EtaleCohomologyFoundations §F.0.4 | line 423 | yes | Cohomological topological invariance, not raw-cochain injectivity: R01. |
| 6.2 | SchemeAndStackFoundations §2.6 | line 4913 | yes | Coherent cohomology and eventual generation/vanishing. |
| 7.2 | SchemeAndStackFoundations §2.5 | line 4827 | yes | Vanishing above the surface dimension. |

The supplier contracts and prose citations resolve to these same sections. None is upward. No addition or supplier-gap record is declared, and no `gap:` or “must provide” contract was introduced. The two prescribed commands completed with the following output:

```text
candidate: RankGapsOnThickCrosses is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 56 roadmaps, 193 edges, 0 problem(s)
```

```text
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Pinned-library evidence was inspected at Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. The following declaration locations record the object audit:

| library files and lines | declarations and boundary checked |
|---|---|
| `Mathlib/AlgebraicGeometry/Morphisms/FlatRank.lean:89`; `Flat.lean:42`; `Finite.lean:42`; `UniversallyInjective.lean:48` and `:60` in the same directory | `Scheme.Hom.finrank`, `Flat`, `IsFinite`, `UniversallyInjective`, `universallyInjective_eq_diagonal`. Rank is defined for a morphism; constancy/local freeness needs the stated hypotheses. Universal injectivity alone does not assert surjectivity. |
| `Mathlib/AlgebraicGeometry/Sites/EtalePoint.lean:37` and `:64` | `exists_fac_of_etale_of_isSepClosed` and `Scheme.pointSmallEtale`; separable closedness suffices for a site point, not for lifting a purely inseparable finite extension. |
| `Mathlib/CategoryTheory/Sites/Point/Skyscraper.lean:222`; `Conservative.lean:259` in that directory; `Mathlib/CategoryTheory/Sites/SheafCohomology/Basic.lean:60` | `Point.skyscraperSheafAdjunction`, `HasEnoughPoints`, `Sheaf.H`. Enough points requires a small conservative family in its specified universe; `H` has sheafification/Ext prerequisites. |
| `Mathlib/LinearAlgebra/Matrix/Defs.lean:56`; `Kronecker.lean:273`; `Rank.lean:132` in that directory | `Matrix`, `Matrix.kronecker`, `Matrix.rank`. Matrices include empty index types; rank is a natural-number truncation of cardinal rank, and the finite field-matrix uses here remain finite. |
| `TauCeti/AlgebraicGeometry/Cohomology/PushforwardAcyclic/Affine.lean:41` and `:113` | `Scheme.Hom.cohomologyPushforwardIsoOfIsAffineHom`, `eulerCharBelow_pushforward_of_isAffineHom`; affine map, quasi-coherence, and the field-linear structure needed for Euler comparison. |
| `TauCeti/AlgebraicGeometry/VectorBundle/ProjectionFormula.lean:187`; `TauCeti/AlgebraicGeometry/Modules/Quasicoherent/Pushforward/BaseChange.lean:147` | `Scheme.Hom.pushforwardTensorPullbackIso`, `Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom`; finite locally free tensor factor and affine base-change hypotheses. |
| `TauCeti/AlgebraicGeometry/VectorBundle/Pushforward.lean:236` and `:517` | `Scheme.Modules.isFiniteLocallyFree_pushforward`, `FiniteLocallyFreeSheaf.rank_pushforward_unit_apply`; the latter is the rank of the pushed unit, not already the entire twisted-class direct-image theorem. |
| `TauCeti/RingTheory/Henselian/Strict.lean:99`; `TauCeti/AlgebraicGeometry/Sites/Etale/GeometricPoint.lean:199` | `IsStrictlyHenselianLocalRing`, `Scheme.GeometricPoint.ofPoint`; residue fields are separably closed, and `ofPoint` explicitly uses `SeparableClosure`. |
| `TauCeti/CategoryTheory/Abelian/FunctorialResolution.lean:128` and `:225` | `CategoryTheory.NatTrans.resolution`, `quasiIso_toResolution_app`; generic resolution infrastructure, not an already constructed étale multiplicative cochain model. |
| `TauCeti/AlgebraicGeometry/LineBundle/Ample.lean:140`; `TauCeti/AlgebraicGeometry/Cohomology/Ample.lean:75`; `FiniteCover.lean:100` in that cohomology directory | `LineBundleClass.IsAmple`, `InvertibleSheaf.eventually_subsingleton_cohomology_tensor_tensorPow_of_isAmple`, `Scheme.Modules.subsingleton_cohomology_of_isAffineOpen_of_card_le`; ampleness does not include global generation of `L` itself. |
| `TauCeti/AlgebraicGeometry/IdealSheaf/MulSequence.lean:213`; `TauCeti/AlgebraicGeometry/EffectiveCartierDivisor/Cohomology.lean:131` | `IdealSheafData.shortExact_mulSequence`, `FiniteLocallyFreeSheaf.eulerCharBelow_pullback_subschemeι_mul`; Euler characteristics in the native statement are truncated, with finiteness and terminal vanishing assumptions. |
| `TauCeti/AlgebraicGeometry/LineBundle/Basic.lean:170`; `TauCeti/AlgebraicGeometry/Cohomology/Basic.lean:73` | `InvertibleSheaf`, `Scheme.Modules.Cohomology`; native invertible modules and Zariski sheaf cohomology, not the new cochain representatives. |

Ownership was searched by objects, including Godement resolutions, coherent regularity, twisted modules, finite-flat pushforward, Frobenius, subframes, evaluation splitting and rank thresholds. There is no second copy of this roadmap on main. The native affine cohomology, projection formula, base change, finite locally free pushforward, ample vanishing and divisor-sequence results are already cited rather than reclaimed as new constructions. The novel uniform ample bounds differ from projective-space CM regularity; the proposed étale multiplicative cochains differ from the supplier's topological Godement resolution. Spectral Godement constructions in SchemeKTheoryOperations are a different target. General gerbes and weighted modules remain with the named suppliers. No competing owner of boards, batches, the threshold or the supply was found in the supplied heads.

The five open revisions of SchemeAndStackFoundations (#2450, #4629, #5447, #6898 and #7182) were read for their scope and ownership; this design neither depends on their additions nor cites an identifier they drop. PurityForFlatCohomology concerns supported flat cohomology and purity, and StackPointsAndResidualGerbes concerns points and residual gerbes of algebraic stacks. Neither owns the charged Godement representatives or uniform thickening estimates here. No conflicting head changing this roadmap was found.

Overlap check: read SchemeAndStackFoundations (main and the five open revisions), PurityForFlatCohomology, StackPointsAndResidualGerbes; shared scheme/site/coherent-cohomology foundations belong to SchemeAndStackFoundations and are cited; supported flat-cohomology purity belongs to PurityForFlatCohomology and is not restated; residual gerbes belong to StackPointsAndResidualGerbes and are not restated; boards and the specialised cochain estimates are owned here. The closest-results/headings list contains no additional roadmap.

The organisation was compared with the formal source's module families and with OAI26TCD's contents (printed p. 7). The latter runs through transition matrices, uniform estimates, opposite charges, Frobenius graphs and the rank-test matrix. This README separates general inputs, boards, cochains, compression, alphabets, thresholds, reservoirs and comparisons. Its Needs lines force, for example, 1.3→2.8→2.9→4.1, 0.4→0.5→5.1→5.2, and 6.1→6.2→6.3→7.1. It is not a one-for-one copy of the paper's sections. In the compared prose no source paragraph, list of exercises, figure or table was reproduced; formulas and necessary technical vocabulary account for the shared short expressions. No executable algorithm was planned, and no route restricted the mathematical theory to selected primes.

Source independence: 22 passages compared with 5 sources; no copied expressive passage found. Counting a source once per numbered section's Locator paragraph, OAI26lib has the largest share, 34 of 49 source–section references. Its module organisation and OAI26TCD's contents were read; the roadmap's grouping is independent and its stated dependencies explain the retained order.

Research link: OpenAI (2026), OAI26TCD §§3–7, uses twisted sheaves, Frobenius pushes and opposite-charge section estimates in its proposed proof of the Tate conjecture for divisors. OAI26lib's `UniformRankGap/Master.lean` explicitly connects these interfaces to a uniform rank gap. This connection rests on the source texts, not a claim that the manuscript is refereed.

Scope: in scope by a maintainers' decision — Decision 1 (“Roadmaps whose headline targets and central notions…”): the OpenAI formal collection carries boards, cochain charges, regular alphabets, thresholds and reservoirs, meeting the covered publication, personal-mathematics and fit tests. The subject is algebraic geometry; source headers identify a preprint and formal repository, not a refereed venue. Native scheme, line-bundle and coherent-cohomology carriers provide the lower interface.

## Not verifiable

- Lean elaboration, elaborated binder checks and one-tactic probes are not available in this design lane. There is no `Suggested.lean` in the design. This report does not certify a future Lean acceptance file.
- The OpenAI formal development was read as source text, not built or imported. In particular its abstract étale integral-base-change assumptions are not a proof that this design's replacement cochain construction satisfies them; R01 gives a concrete failure.
- The full future gap theorem and the proposed Hermitian-pencils continuations cannot be checked against current roadmap files under those names; R11 identifies the resulting unsupported ownership statements. The supplied brief does not identify this design's human author, so no author-name comparison beyond the named source authors can be made.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "5908d4dec469734cf2a6e340d4cba607a477c6ea", "job": "REV-DESIGN-RankGapsOnThickCrosses", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
