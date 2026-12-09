# Review of SheafConvolutionOnAbelianVarieties (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `b1afaa5`. The change closes the bounded-norm orbit Hodge-locus contract by citing ShimuraData §3.19, which this pull request adds. That section states the Cattani–Deligne–Kaplan theorem and its orbit form, with the hypotheses that §9.3(a) and (c) use, so §9.4, which rests on §9.3, still holds; no finding. There is one small correction: §9.3's changed *Needs:* line omits the comparison of analytic and algebraic connected components that route (c) uses. There is also one format note on untouched text. Nothing is left for a human to decide.

## C01 — The route for §9.3(c) passes from analytic to algebraic connected components, an input its changed *Needs:* line does not list

An implementer following route (c) needs one more input at the step "the isometries form a union of its connected components because flat continuation preserves them". Flat continuation only shows that the isometry classes are open and closed in S^(K) ≅ Z_K^an, so they form a union of connected components of the analytic space. To take their image under the finite map π_K as a closed algebraic subset, those components must be analytifications of components of Z_K. ShimuraData §3.19 takes exactly this step from ComplexComparisonPartII §C4.5 (`analyticConnectednessComparison`, item 1: for X locally of finite type over ℂ, π₀(X^an) → π₀(X) is a bijection) when it derives its own orbit form. It does not state the step for the isometry part, though. The §9.3 *Needs:* line (line 1268), the Layer 9 Dependencies (line 1290) and the ComplexComparisonPartII contract (line 1398) all omit §C4.5.

Adding "ComplexComparisonPartII §C4.5" to the §9.3 *Needs:* line and to the Layer 9 Dependencies would repair this. ComplexComparisonPartII is on `main` and is already a supplier, so the supply direction does not change.

## N01 — Untouched text: README, throughout: locators of the form "<source id> line N" point into text extractions no reader holds

The README has 143 of these, the same number as at the merge base. Two examples: "CDK line 54" in the sentence directly after the changed ShimuraData paragraph (line 1450), and "LS line 1698; … CDK line 54" in §9.4 (line 1272). The theorem and printed page beside each one are the citation. The line numbers could be removed in a separate pull request.

## Verified sound

| statement | instances tried | values computed (this README / supplier or source) | result |
|---|---|---|---|
| §9.3(a): R_V closed algebraic, now via ShimuraData §3.19 `orbitHodgeLocus` | S=Y(3), V=H¹ of the universal elliptic curve, u₀=id at (s,s) | K=Q(id,id)=rank·1=2>0 (the K>0 branch); Γ(3) torsion-free, transport Hodge iff the lift returns to τ₁: R_V=Z(id)=diagonal | both sides give the closed diagonal |
| §9.3(a), the constant case | V constant on connected S | id is a global flat (0,0) section: R_V=S×S; §3.19: Z(id)=component of S×S through (s,s)=S×S | agree |
| §9.3(c) via `boundedNormHodgeClasses` | Y(3), x with j≠0,1728, Hom(V_x,V), K=2 | Hodge class norm=2·deg; S^(2)=zero section ∪ 24 isomorphisms over the 12-point fibre (|PSL₂(𝔽₃)|=12, Aut E=±1) | finite over S; closed image of 12 points; agree |
| Line 1448, the contract as now restated | constant ℤ on 𝔸¹, Q=xy; u₀=1/2 | Q(1/2,1/2)=1/4: S^(1/4) is only the zero section; clearing the denominator (m=2) gives K=1, sheets u∈{−1,0,1}; S^(4) has 5 sheets, degree 5 | "after clearing one denominator" needed on both sides |
| "algebraic space finite over the base" (line 1448, §9.3(c)) against §3.19's "reduced variety Z_K, π_K finite" | — | finite ⇒ affine, so Z_K is a scheme; Mathlib: finite ⇒ proper, so π_K(Z′) closed | the README claims less than the supplier gives; consistent |
| CDK locator (§9.3, line 1448) | CDK p.2, footer "2" | Thm 1.1 (CDK line 54): S nonsingular, weight 0, polarized, integral classes, S^(K) algebraic and finite over S; Cor 1.3 (line 59): orbit locus algebraic | locator and hypotheses match §3.19 and §9.3 |
| §9.4 (cites §9.3(a),(c)); sampled | LS Prop 4.11, p.37 (LS line 1698), proof pp.37–38; d=1 | LS: n≥2, ample class, some m quasi-finite; README: n≥2, smooth open of \|L\|, some m with finite fibres; LS line 1713 uses CDK Cor 1.3 for Z_m closed; d=1: M a point | agree |
| C01: the components step of §9.3(c) | constant ℤ, Q=xy, K=1 | isometries u=±1 are 2 of 3 analytic sheets of S^(1); an algebraic union needs π₀(Z^an)≅π₀(Z) (§C4.5 item 1) | input absent from the *Needs:* line |

- Previous review (of the roadmap's own pull request, at faf245b): no finding, so nothing to account for.
- Diff: README only, four lines replaced. No heading, layer, statement, Check or Lean declaration is added, removed or renumbered. `Suggested.lean` and `metadata.toml` are unchanged. "bounded-norm" now occurs only at line 1448.
- Seeded sample: of its 15 targets, only §9.4 falls in affected text. The other 14 lie in untouched text the change does not affect. Source locators checked: 3 (LS Prop 4.11 p.37; CDK Thm 1.1 and Cor 1.3, p.2).
- Cross-roadmap citations resolved: ShimuraData §3.19 at this head (line 689), with its consumer sentence naming §9.3 (line 1531), and §§3.1–3.4; ComplexComparisonPartII §C4.5 on main (line 2053). The seven other open pull requests that change ShimuraData (#4186, #4189, #4349, #4355, #4396, #4628, #4629) all end its Layer 3 at §3.18. #4628 and #4629 change only lines 656 and 690 of this README.
- Library declarations opened at the pin: Tau Ceti `TauCeti.Hodge.HodgeStructure.Hom.exists_toIntLinearMap_eq_iff` (Geometry/Hodge/InternalHom/Basic.lean:599) and `TauCeti.Hodge.IsPolarization.internalHom` (Geometry/Hodge/InternalHom/Polarization.lean:55). Tau Ceti has no carrier for a variation of Hodge structure (Geometry/Hodge/PeriodDomain.lean has only period-domain points), so the docstring's statement that §§9.2–9.4 are not statable stands. Mathlib: finite ⇒ proper (AlgebraicGeometry/Morphisms/Proper.lean:67).
- Automatic checks: the worker's run passed every check. My own run against `origin/main` passes every check except outside-folder, which lists this pull request's other 22 folders (its own). Dependency check: `depcheck: 34 roadmaps, 172 edges, 0 problem(s)`, with no UPWARD or CYCLE line; ShimuraData is at position 125 in the merge order and this roadmap at 349.
- Elaboration: `lake env lean` on `Suggested.lean` gives four "declaration uses `sorry`" warnings (lines 78, 86, 98, 115) and nothing else. `#check @name` for all 8 declarations: no section variables, types as in the README, unchanged.
- Files changed outside the folder: none beyond the 22 folders named as the pull request's own.

Downstream use: §9.3(a) (R_V closed algebraic), the statement the change touches, 4 clauses: smooth base S×S → §9.3 hypothesis; weight-zero polarized integral Hom variation → §9.3 API (ShimuraData §3.4 `integralVariationMk`, Tau Ceti `internalHom`, `IsPolarization.internalHom`); orbit Hodge locus closed algebraic → ShimuraData §3.19 `orbitHodgeLocus`; Z(id)=R_V → §9.3 API, third bullet. §9.3(c) (full-isometry fibres closed), 3 clauses: bounded-norm classes finite over S → ShimuraData §3.19 `boundedNormHodgeClasses`; analytic components = algebraic components → none listed (C01: ComplexComparisonPartII §C4.5); closed image → Mathlib finite ⇒ proper.

Overlap check: read MordellLawrenceVenkateshPartII (open head and main), MixedHodgeModulesAndIrregularHodgeTheory and SpringerResolutionAndCharacteristicCycles (the list by results is empty); nothing shared. MordellLawrenceVenkateshPartII consumes this roadmap's §§0.2, 3.1 and 3.3. The other two convolve on A¹ and on Steinberg-type kernels. The changed object, bounded-norm Hodge classes with their orbit Hodge loci, has one owner, ShimuraData §3.19. Elsewhere CDK is only cited as context: LogicAndDefinabilityInNumberTheory, lines 1794 and 2003. ShimuraVarieties §3.7 uses Bakker–Klingler–Tsimerman for Borel algebraicity, not for Hodge loci.

Source independence: changed passages only; 3 passages (the route sentences of §9.3(a) and (c), the ShimuraData paragraph at line 1448) compared with 2 sources (CDK lines 47–62, LS lines 1707–1715); at most 3 consecutive words shared ("finite over S"). No layer is added, removed or reordered, so the arrangement was not compared again (largest share LS, as in the earlier reviews).

Research link: §9.4 is Lawrence–Sawin (2020) Proposition 4.11, quasi-finiteness of the isogeny-pullback period map for hypersurfaces in abelian varieties, which rests on Cattani–Deligne–Kaplan (1994) Corollary 1.3. The earlier layers are the Krämer–Weissauer convolution monodromy that LS use for their Shafarevich theorem. This rests on the README's motivation, LS §4 and CDK §1.

## Not verifiable

- none.

## Source issues

- none

## For the human reviewers

- none
