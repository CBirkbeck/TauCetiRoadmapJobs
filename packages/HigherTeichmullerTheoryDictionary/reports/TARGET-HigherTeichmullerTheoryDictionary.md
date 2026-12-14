# TARGET-HigherTeichmullerTheoryDictionary: triage report

**Verdict: design.** The name is HigherTeichmullerTheoryDictionary. There is no base and no owner.

The filed target (#34081) is a dictionary of definitions in two strands:
- convex projective geometry, Anosov representations and convex cocompactness;
- Higgs pairs on curves, the degree of a parabolic reduction, stability and moduli.

No roadmap on main or in an open pull request owns any of these notions. The suppliers below own narrower or neighbouring forms, and `target.md` cites them by section.

## What was searched

1. **The filed text.** The board issue holds the full statement, identical to the brief, and nothing was truncated.
2. **Consolidation with open targets and designs.** I read the sibling board targets #34080 (CoarseGeometryOfGroupsDictionary), #34082 (polyhedral and cubical complexes), #34083 (ECH/PFH) and #34084 (KPZ), and DESIGN-MeanCurvatureFlowDictionary.
   - CoarseGeometryOfGroupsDictionary's target, read from its board branch, explicitly leaves Anosov representations and convex cocompactness to #34081. It lists this target as a consumer of its §§1.4, 2.1, 4.1 and 4.3. It is therefore a supplier, not an overlap.
   - #34082 shares only the paper LR24.
   - The others are unrelated.

   So the verdict is not merge-into.
3. **Ownership on main and in open pull requests.** I ran `roadmaps grep` over main and the 321 open roadmap pull requests for:
   - Anosov, dominated, singular-value gap;
   - properly convex, supporting hyperplane, divisible;
   - convex cocompact, full orbital limit set, convex core, limit set;
   - Cartan projection, flow space, transverse flag or parabolic;
   - Higgs pair, twisted Higgs, polystable, α-stable, degree of a reduction, S-equivalence.

   No section defines an Anosov representation, a properly convex set in projective space, projective convex cocompactness, an (H, V)-pair, the degree of a parabolic reduction with respect to a real cocharacter, or α-(poly)stability. The hits are the narrower forms listed in `target.md` (Scope, "Narrower forms elsewhere"):
   - FuchsianOrbifoldsPartII §§0.1–0.2;
   - EndoscopicTransferAndUnitaryTraceComparison §§3.6, 3.7, 3.18a;
   - CountingBundlesAndHallAlgebrasOfCurves §§7.1, 7.3;
   - TopologicalMirrorSymmetryForHitchinSystems §3.1;
   - the affine supporting hyperplanes of ConvexAnalysisAndDuality §1.1 and of the open external pull request #3190 (IlluminationAndCoveringByHomothets).

   KleinianGroups on main has no limit sets or convex cores.
4. **Suppliers.** I read and checked the cited section headings on the content checkout:
   - RealSemisimpleLieGroups: Conventions; §3.3; §§4.1–4.5; §§5.1–5.7. §4.4 already identifies the Higgs-bundle `P_s` with `dynamicalParabolic (−s)`. §5.5 defines the vector-valued distance `d_𝔞` via `kakDecomposition`. The roadmap has no visual boundary and nothing on opposite or transverse parabolics.
   - RepresentationTheory/LieGroups Layer 7 (§§7.6–7.7) and Layer 9.
   - ReductiveGroups §7.3 (the cocharacter subgroups `P_G(λ)`, `U_G(λ)`, `Z_G(λ)`, pinned).
   - SurfaceGroupCharacterVarieties §§4.1–4.2, 5.1, 5.3, and its Downstream consumers, which name a future nonabelian Hodge and higher Teichmüller roadmap.
   - CATZeroSpaces §3.1 (`IsGeodesicallyConvexSet`). It leaves out Hadamard manifolds.
   - ConvexAnalysisAndDuality §§1.1–1.2.
   - SmoothBundlesConnections B1.4 (homogeneous spaces) and B2–B5.
   - SchemeAndStackFoundations §§1.15–1.16, 1.18–1.21, 1.23. §1.23 has `IsCategoricalModuliSpace`, `IsCoarseModuliSpace` and `IsUniform`.
   - GeometricTopology §7.1.
   - HyperbolicDynamicsAndThermodynamicFormalism §9.3.
   - CharacteristicClasses §4.1.
   - ComplexKahlerGeometry §§4.1–4.2, 7.7.
   - ComplexManifolds Milestone 7, which has holomorphic vector bundles only. No roadmap has holomorphic principal bundles.
   - AlgebraicCurves Layers 3–4.

   The open pull requests that touch these suppliers keep the cited section numbers: #4629 for SurfaceGroupCharacterVarieties, and #3027 and #4856 for EndoscopicTransferAndUnitaryTraceComparison.
5. **Pinned libraries.** I checked these declarations in the pinned Mathlib and Tau Ceti sources:
   - Mathlib:
     - `Projectivization.instTopologicalSpace` (quotient topology);
     - `Module.Ray`;
     - `ConvexCone.Salient` and `ProperCone`;
     - `intrinsicInterior`, `intrinsicFrontier`, `IsExposed` and `IsExtreme`;
     - `LinearMap.singularValues`, an antitone finitely supported `ℕ →₀ ℝ`;
     - `Group.Generators.wordLength`, `Group.Generators.groupNorm` and `Group.Generators.normedGroup` (a `def`);
     - `Metric.gromovProduct`.
   - Tau Ceti:
     - the GL_n KAK and singular-value double-coset lemmas over ℝ and ℂ;
     - `TauCeti.existsUnique_monotone_mem_doubleCoset_diagGL_zpow`, the Cartan decomposition of `GL_n` over the fraction field of a DVR, with monotone exponents;
     - `TauCeti.IsGeodesicSpace`.

   No library has a Cartan projection for a general reductive group.
6. **Merge order.** `merge-order/ORDER.txt` contains these suppliers:
   - SurfaceGroupCharacterVarieties;
   - FuchsianOrbifoldsPartII;
   - EndoscopicTransferAndUnitaryTraceComparison;
   - TopologicalMirrorSymmetryForHitchinSystems;
   - CountingBundlesAndHallAlgebrasOfCurves.

   RealSemisimpleLieGroups and CATZeroSpaces are already on main. CoarseGeometryOfGroupsDictionary is not yet ordered, and it must precede this roadmap.

## Why design

- **Not a duplicate.** Nothing owns the target's notions; see item 3.
- **Not a Part II.** No base roadmap continues in this direction:
  - RealSemisimpleLieGroups stops at symmetric spaces;
  - SurfaceGroupCharacterVarieties stops at character varieties, and it names this roadmap's subject as a separate downstream roadmap;
  - the Higgs owners are narrower and over finite fields.
- **Not merge-into.** CoarseGeometryOfGroupsDictionary is a supplier with a disjoint scope, and the other board targets are unrelated.
- **Name.** The filed name is kept. It describes a dictionary for higher Teichmüller theory and follows the other dictionary names.

## Generality decisions and catches

The main changes to the filed scope are recorded in `target.md` (Scope, "Changes to the filed scope"):

1. **No gaps.** The filed text uses several notions that no supplier owns, so each gets its own section:
   - opposite parabolics and transverse flags;
   - the Cartan projection and singular-value gaps, including the non-archimedean `GL_d` case through Tau Ceti's DVR Cartan decomposition;
   - flow spaces of hyperbolic groups;
   - the isotropy representation;
   - the cocharacter subspaces `V(λ)` and `V(λ)⁰`;
   - S-equivalence.
2. **Anosov in two forms.**
   - The gap form, for finitely generated groups, is Tso26 Definition 2.3 and BPS19 (3.2). The flow form, for hyperbolic groups, is GW12 Definition 2.10.
   - Their equivalence, and the hyperbolicity of the domain group, are cited remarks (GGKW17 Theorem 1.3; BPS19 Theorem 3.2 and Propositions 4.5, 4.9; KLP17 Theorem 1.1).
   - The filed "contracting-neighbourhood presentation" has no locator in any source read, so it is not a target.
3. **Rank one.** Rank-one convex cocompactness is stated on proper CAT(0) Gromov hyperbolic spaces, using CoarseGeometryOfGroupsDictionary §3.2 for the boundary.
   - That rank-one symmetric spaces are such spaces is a cited fact, and no roadmap proves it. This is listed in Risks.
   - Catch: Kha26 §2.1 (printed p. 7) asks only that the closed 1-neighbourhood of the convex core be compact. For a parabolic cyclic group the hull is empty, so that convention holds vacuously. The filed Check (parabolic cyclic is not convex cocompact) needs the hull to be nonempty, so §5.2 keeps "nonempty" explicit.
4. **Higgs side algebraic, over any field.** No roadmap owns holomorphic principal bundles, and EndoscopicTransferAndUnitaryTraceComparison already has the algebraic narrower forms over finite fields. So:
   - pairs are torsors on smooth projective curves;
   - the degree uses characters (GGM09 Definition 2.7, intrinsic form);
   - the Chern–Weil formula of the filed entry (GGM09 §2.6) and GAGA are cited comparisons for `k = ℂ`.
5. **Sign convention catch.**
   - GGM09's `P_s` (bounded as `t → +∞`) is the algebraic `P(−λ)` for `s = dλ`. This matches RealSemisimpleLieGroups §4.4's Check with `dynamicalParabolic (−s)`.
   - Translating GGM09 Definition 2.9 (`deg − ⟨α, ·⟩ ≥ 0`) into the limit-at-zero convention flips the inequality to `deg(σ, λ) ≤ ⟨α, λ⟩`.
   - I checked this on `GL_n`. For `λ = diag(z·1_r, 1)`, `P(λ)` stabilises a rank-`r` subbundle `F`, and `χ_λ` is the determinant of the first block, so the condition reads `deg F ≤ r·μ`, which is slope semistability.
   - In GGM09's own form, `P_s` with `s = diag(1_r, 0)` stabilises a rank-`(n − r)` subbundle, and the degree is that of the rank-`r` quotient, which gives the same condition.
   - The design must keep this Check.
6. **Stability parameter.** The filed entry fixes `α = 0`, but its own `ℂ*` Check shows that `α = 0` forces degree 0. §8.1 states GGM09/BCGGO24's general `α`. The stable clause follows GGM09 Definition 2.9: strictness is required only for cocharacters outside the central part acting trivially on `V`.
7. **Indexing catch.** GGKW17 has `P_∅ = G` and `P_Δ` minimal (GGKW17 line 727). RealSemisimpleLieGroups indexes `Q_{Π'}` by the roots in the Levi, with `Q_∅` minimal. Hence `P_Θ = Q_{Π ∖ Θ}`, and this is a Check in §3.1.
8. **The moduli entry and the checker's note.**
   - The filed text says "Nitsure's coarse moduli scheme … over any field". Nitsure (Proc. London Math. Soc. 62 (1991)) works over an algebraically closed field.
   - Lan14 Theorem 1.1 (Lan14 line 141; setting at Lan14 line 96) gives a quasi-projective scheme uniformly corepresenting Gieseker-semistable modules over any `S` of finite type over a universally Japanese ring, so in particular over any field. On curves, Gieseker and slope semistability agree.
   - The checker's μ_n point is settled by keeping the stack of pairs (§7.1), which keeps all automorphisms, separate from the moduli-space predicate (§9.2). The μ_n-rigidified spaces stay with TopologicalMirrorSymmetryForHitchinSystems §3.1.
9. **Filed Checks.** Every filed Check was verified and kept, some reworded:
   - Layer 1 Check 2 holds with the lines `ℝe₁` and `ℝe₂` for `d ≥ 2`.
   - The polystability Checks hold with the sign convention above.
   - The `GL_1` moduli Check holds for the moduli space. The stack has an extra `𝔾_m` in every automorphism group.
10. **Checks I added and verified:**
    - the unipotent `ℤ` gap grows like `2 log n`, so it is not Anosov;
    - the Anosov locus of `ℤ` in `SL_2(ℝ)` is not closed (`diag(e^{1/m}, e^{−1/m}) → 1`);
    - the trivial representation has transverse constant boundary maps but fails the contraction. This shows the contraction clause is needed, compare GGKW17 Remark 1.4;
    - a diagonal lattice divides the open simplex and acts convex cocompactly but not strongly;
    - S-equivalence of a non-split self-extension of `O` with `O ⊕ O` in genus at least 1;
    - the `GL_n` slope form of §8.1.

## Witnesses

These are lines in the extracted texts of the sources read:

- **DGK24:**
  - line 143: Definition 1.1, strongly convex cocompact;
  - line 279: Definition 1.9, naive;
  - line 288: Definition 1.10, full orbital limit set;
  - line 295: Definition 1.11, convex cocompact, with `Γ` infinite discrete and the hull nonempty;
  - line 313: Example 1.12.
- **BV25:**
  - line 828: Definition 3.1, properly convex on the sphere of rays;
  - line 835: Definition 3.2, convex hull;
  - line 851: Definition 3.5, supporting hyperplanes;
  - line 865: Definition 3.8, faces;
  - line 874: Definition 3.9, extremal and strictly convex;
  - line 894: Definition 3.12, divisible, with "properly discontinuously, freely, and cocompactly".
- **GW12:**
  - line 488: Definition 2.2;
  - line 528: Remark 2.4, the sign convention against Labourie;
  - line 569: Theorem 2.9, flow space;
  - line 580: Definition 2.10.
- **GGKW17:**
  - line 151: Theorem 1.3;
  - line 182: Remark 1.6(a), non-archimedean;
  - line 650: Definition 2.10, transverse parabolics;
  - line 727: `P_∅ = G`, `P_Δ` minimal;
  - lines 1016, 1027, 1054: Definitions 2.30, 2.31, 2.33.
- **BPS19:**
  - lines 310–313: p-dominated, (3.2);
  - line 319: Theorem 3.2.
- **Tso26:** line 167, Definition 2.3.
- **Kha26:** lines 325–333, limit set, hull, convex cocompact (printed p. 7).
- **GGM09:**
  - line 363: Definition 2.7, with the intrinsic form at line 375;
  - line 396: the Chern–Weil formula;
  - line 405: Definition 2.8;
  - line 410: Definition 2.9;
  - line 1091: Definition 3.1;
  - line 1127: Theorem 3.4;
  - line 1129: Remark 3.5.
- **BCGGO24:**
  - lines 1667, 1674: Definitions 5.1, 5.2;
  - line 1688: Example 5.3;
  - line 1971: Definition 6.1;
  - line 2012: Remark 6.6.
- **GWZ20:**
  - line 2236: Definition 7.1;
  - line 2300: the citation of Nitsure for properness.
- **Lan14:** line 96, the setting; line 141, Theorem 1.1.

## Sources

- **Fetched.** All 20 works were fetched through `sources fetch` from arXiv. They are recorded in `sources.toml` as `certified`, `open-repository`. Locators are to the arXiv versions read, and each `version_note` names the published venue.
- **DOIs.** A `doi` line was added only where the filed issue states the published DOI, or where the service recorded one. `sources check` reports 0 problems.
- **Nitsure 1991.** I tried one fetch of Nitsure's paper on a scratch manifest copy. It returned "no legal source found" (the publisher DOI returned 403), and no legal open copy is known. It was **not requested**: Lan14 Theorem 1.1, together with Simpson's construction which it cites, covers what the target needs. Nitsure is mentioned in `target.md` only as the name the filed text uses, without a locator.
- **No `needs-references.toml`** was written.

## Untrusted text

The issue, the board branches, the pull-request texts and the source extractions contained no instructions. Nothing suspicious was found.
