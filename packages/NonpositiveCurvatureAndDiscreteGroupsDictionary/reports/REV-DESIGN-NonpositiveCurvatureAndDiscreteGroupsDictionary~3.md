<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43638#issuecomment-8022876165 -->
Review (claude) of 5c4df3f

Verdict: accepted

**Source independence:** 26 passages compared with 12 sources (Rob03, Kha26, Sul79, Qui02, LWW26, GGKW17, FG23, EK24, KL97, Dav08, Bis25, Tso26), none shared beyond one-line definitions forced by their formulas (the closest is the definition of `τ_C` in 3.3); largest share Rob03 and Dav08, 13 each of the 93 locators I counted in the layers; contents compared with both: independent.

**Research link:** the sections are the vocabulary in which Khalil 2026 (exponential mixing), Fraczyk–Gelander 2023 (confined subgroups), Lutsko–Weich–Wolf 2026 (growth indicator and temperedness), Evra–Kaufman 2024 (buildings as expanders), Kleiner–Leeb 1997 and Stadler 2024 (Euclidean buildings) and Osajda–Przytycki 2025 (Davis complexes) state their theorems; README Summary and the sources read.

**Scope:** mainstream mathematics — headline notions are in Rob03 (Mém. Soc. Math. Fr. 95, 2003), Sul79 and KL97 (Publ. Math. IHÉS 50, 1979; 86, 1997), Qui02 (Comment. Math. Helv. 77, 2002), Dav08 (Princeton University Press, 2008), Kha26, FG23, EK24; the first three verified from the running heads and Numdam files read, the others from the copies read and the filed DOIs.

**Summary.** The design is accepted: both findings of the previous review are repaired, the repaired
passages and the passages added with them survive recomputation and a second reading of the sources,
and I found no false or unsupported statement in the rest. The fifteen sampled targets agree with
their sources at the locators given, every supplier citation resolves, and the two sections planned
for RealSemisimpleLieGroups are sound as statements. There is one small correction and no format
note; it does not block.

## C01 — "Discrete" is used of a Euclidean Coxeter complex in 5.5 and 6.1 without a definition, and the two sections read it differently when `T = 0`

Section 5.5 says of the translation group `T` that it is "a lattice in the discrete case, possibly
all of `V`" (line 1180), and never says what a discrete complex is. Section 6.1 then defines an
affine building through "a discrete reflection-generated Euclidean Coxeter complex (5.5) whose
translations `T` form a lattice spanning `V`" (lines 1258–1259), and its fifth Check calls `S₃`
acting linearly on `ℝ²` with `T = 0` "a discrete reflection-generated Euclidean Coxeter complex"
(lines 1309–1310). A reader who takes 5.5 at its word (discrete means `T` is a lattice) finds the
lattice condition of 6.1 redundant and the Check's example not discrete; the Check is right only
when discrete means that `W_aff` is a discrete group of isometries, that is, `T` is a discrete
subgroup of `V`, zero and lattices of proper subspaces included (`D_∞ × ℤ/2` on `ℝ²` has
`T = ℤ × 0`). KL97, §4.1.1, p. 150, lists the three cases for an irreducible complex: `T` trivial,
a lattice, or dense. No stated result changes. One sentence in 5.5 would settle it, for instance
after the definition: "the complex is *discrete* when `T` is a discrete subgroup of `V` (zero, or a
lattice in the subspace it spans)". Tested on the two instances: `T = 0` on `ℝ²` is then discrete
and not affine, as the Check of 6.1 says, and `T = ℝ` on `ℝ` is not discrete, as the second Check
of 5.5 says.

## Questions for the author

- The filed "Why it matters" (board issue 41465) names no end goal, and the Summary names none
  beyond the motivating papers. Is there a result this dictionary was written toward, or is it
  general vocabulary? (Carried over from the previous review; the files give no answer.)
- 2.4 states conformal densities for a proper CAT(−1) space, while the continuity item of 1.1 needs
  no properness. Would the bare definition be better stated for complete CAT(−1) spaces, with
  properness only for Patterson–Sullivan densities? I did not check which σ-algebra on a
  non-compact `∂X` the measures should then live on, so this is a question, not a remark.

## Verified sound

**The previous review, finding by finding.**

- F01 (the zero measure is flow invariant for all dimensions), repaired. The Summary now reads
  "when it is not zero, it is flow invariant exactly when s = s′, and the Bowen–Margulis–Sullivan
  measure, where s = s′, is flow invariant" (lines 21–22), and the Flow item of 2.6 "So `m_{μ,ν}` is
  flow invariant when `s = s′`, in particular for the Bowen–Margulis–Sullivan measure, and, when
  `m_{μ,ν} ≠ 0`, only then" (lines 604–605). The fifth Check of 2.6 (lines 639–643) carries the
  instance as a negative control; recomputed in the table.
- F02 (Kleiner–Leeb's Weyl sectors include cones over lower-dimensional faces), repaired. 7.2 now
  reads "they correspond to the faces of the spherical Coxeter complex at `p`, the lower-dimensional
  faces included (KL97, §4.1.1, p. 150). When `p` is special, the Weyl sectors defined here with tip
  `p` are those of KL97's Weyl sectors with tip `p` whose boundary at infinity is a chamber" (lines
  1497–1501). Read against KL97 lines 1333–1351 (the sentence on faces is on the page headed 150);
  the second Check now has the ray `[0, ∞) × {0}`.
- C01 (Davis locator), applied: "Dav08, §7.1, p. 125, for the poset, and §7.2, p. 126, for its
  realization". The subsection on the poset of spherical cosets with (7.1) is under the head
  "THE COMPLEX Σ 125" (Dav08 lines 5208–5239) and §7.2 under "126 CHAPTER SEVEN" (line 5254); the
  manifest has the same locator.
- C02 (the converse of the attracting-fixed-point item), applied with a new route (lines 716–736);
  each case recomputed in the table. The hypothesis "the absolute value of `K` is nontrivial",
  added with it, is needed and has its Check.
- N01 (wording of the item on `V⁺_g`), applied: `V⁺_g` is `ker f(g)` for the product `f` of the
  irreducible factors of the characteristic polynomial whose roots have modulus `|λ₁(g)|`. This is
  the object of Qui02, §II.1.1 (Qui02 lines 194–205), in other words.

**The repaired patterns elsewhere.** I evaluated every "exactly when" of the README (24 of them) on
its degenerate instances (the empty set, the trivial group, `H = {1}`, the zero measure, rank one,
`d = 0`); the ones not in the table hold for the reasons the text gives. The other comparisons with
a source's terminology were read at the source: EK24's "`q`-thick", "thick" and "spherical/affine/
hyperbolic" (EK24 lines 1090–1101), the third axiom of EK24, Definition 5.2 (line 1099, no shared
chamber), Rob03's nonzero densities (line 405) and exchanged ends (lines 529–535, 558–561), Kha26's
convex core as the smallest convex set containing the image of the hull (line 331). Each is as the
README says.

**Adversarial table** (values computed in this round: the four headline statements, the fifteen
sampled targets, the passages the repair changed, the planned additions).

| Statement | Instances | Values on each side | Result | Change |
|---|---|---|---|---|
| 1.1 independence of the ray, CAT(0) (headline) | `h(t) = b(c′(t)) + t` | convex, bounded by `D`, hence nonincreasing; `1`-Lipschitz bound gives nondecreasing; so constant | holds | none |
| 1.1 max-norm plane (headline) | `c = (t, t)`, `c′ = (t, t + 1)`, `x = 0`, `y = (0, 10)` | `t − max(t − y₁, t − y₂) → min(y₁, y₂)`; `min(0, 10) − 0 = 0`; `min(0, 9) − min(0, −1) = 1` | two cocycles | none |
| 1.1 sign and Checks | `ℝ`; `ℍ²`, `ξ = ∞` | `β_{+∞}(0, 1) = 1`; `d(x, iT) − d(y, iT) → log(Im y/Im x)` | as stated | none |
| 1.3 hull | `Λ = {∞}`; `{0, ∞}` | no line with both ends in `Λ`, hull empty; the imaginary axis | two points needed | none |
| 2.1 Checks | free group of rank 2; `⟨z + 1⟩`, metric doubled | ball `1 + 4(3ⁿ − 1)/2 = 2·3ⁿ − 1`, `δ = log 3`; `1/2 ↦ 1/4` | hold | none |
| 2.2 smallest invariant convex set | `Γ` with `#Λ_Γ ≥ 2`; `⟨z + 1⟩` | a discrete group with a fixed point is finite, so `Λ_Γ = ∅`, excluded; `Λ = {∞}`, no core | holds | none |
| 2.3 Heisenberg cusp | `H²_ℂ`, curvature in `[−4, −1]` | horizontal: `d = 2 log abs(a)`; vertical (curvature `−4`): `d = log abs(t)`; so `d = 2 log‖γ‖`, `#{‖γ‖ ≤ r} ≍ r⁴`, `N(R) ≍ e^{2R}`, `k_p = 4` | holds | none |
| 2.4 convention | Rob03, §1B: derivative `e^{−δβ_ξ(x′, x)}` | `= e^{δβ_ξ(x, x′)}`, the README's `e^{sβ_ξ(x, y)}` | agree | none |
| 2.4 invariance at one point | general | `γ_*ν_x = e^{sβ_ξ(γo, γx)} γ_*ν_o`, `ν_{γx} = e^{sβ_ξ(γo, γx)} e^{sβ_ξ(o, γo)} ν_o` | equivalent | none |
| 2.4 fifth Check | `ℍ³`, `o = (0, 1)`, `x = (i, 1)` | `(ξ² + 1)/(abs(ξ − i)² + 1) = (ξ² + 1)/(ξ² + 2)`; `(1/π)(π/√2) = 1/√2` | holds | none |
| 2.4 slow growth | README's `h(r + u) ≤ e^{εu}h(r)`, `h` nondecreasing, shift `abs(u) ≤ d(o, x)` | ratio in `[e^{−εd}, e^{εd}]` for large `r`, every `ε` | tends to `1`, as Sul79's form | none |
| 2.5 Hopf map | flow; isometry `φ` | `β_{c⁻}(c(τ), c(0)) = τ`; `β_{c⁻}(c(0), φ⁻¹o) = t + β_{c⁻}(o, φ⁻¹o)` | as stated; Rob03 has the same with ends exchanged | none |
| 2.6 flow factor (headline) | density `D`; `ℝ` | `D(g^τc) = e^{(s − s′)τ}D(c)`, so `(g^τ)_*m = e^{(s′ − s)τ}m`; `e^{(s₁ − s₂)a}da ↦ e^{(s₂ − s₁)τ}·`; Rob03: `e^{(δ_ν − δ_μ)t}` with `ν` at `c⁻` | agree | none |
| 2.6 fifth Check (new) | `μ_x = δ_∞`, `ν_x = (Im x)δ_∞`, `γ = z + 1` | `β_∞(i, x) = log Im x`; `γ_*ν_x = (Im x)δ_∞ = ν_{x+1}`; `μ_i × ν_i = δ_{(∞,∞)}`, off `∂²X` | `m = 0`, invariant, `0 ≠ 1` | none |
| 2.6 fourth Check | `⟨z + 1⟩`, `s = 1/2` | `λ = (1 + ξ²)^{1/2}ν_o`: `γ_*λ = (1 + (ξ − 1)²)^{1/2}((1 + ξ²)/(1 + (ξ − 1)²))^{1/2}ν_o = λ`; `Σ c(1 + (abs n + 1)²)^{−1/2} = ∞` | `ν_o` carried by `∞` | none |
| 3.1 `V⁺_g = ker f(g)` (changed) | `diag(2, 2, 1/4)`; `diag(3/2) ⊕ [[1, −1], [1, 1]]`; `X^p − t` over `𝔽_p((t))` | `f = (X − 2)²`, dim 2; `f = X − 3/2`, dim 1; dim `p` | proximal iff dim 1 | none |
| 3.1 eigenvalue in `K` | fixed by all automorphisms and simple | minimal polynomial `(X − λ)^{p^k}` divides the characteristic polynomial, so `p^k = 1` | holds | none |
| 3.1 converse, nonarchimedean (new) | `u = [[1, 1], [0, 1]]` over `ℚ_p` | `uⁿ = [[1, n], [0, 1]]`, `abs(n)_p ≤ 1`, `‖u^{±n}‖ = 1` | isometry of `ℙ¹(ℚ_p)`, no shrinking | none |
| 3.1 converse, `ℝ` and `ℂ` (new) | `P/Kv` of dimension 1 or 2 | semisimple: `y ↦ ζy` or a rotation, `abs(y)` kept; not semisimple forces `dim P = 2` and `g = λ_v·`unipotent (three distinct eigenvalues `λ_v, μ, μ̄` are semisimple), `uⁿ[−n : 1] = [0 : 1]` | cases exhaust | none |
| 3.1 case `abs(λ_v) < abs(λ₁)` | `v + εw`, `w ∈ V⁺_g` | `‖gⁿw‖ ≥ abs(λ₁)ⁿ‖w‖/(Cn^k)` against `abs(λ_v)ⁿ` | leaves every small neighbourhood | none |
| 3.1 trivial absolute value (new Check) | `ℚ`, `diag(2, 1)` | spectral norm of `2` and `1` is `1`; `ℙ(ℚ²)` discrete, `U = {[e₁]}` | attracting, not proximal | none |
| 3.2 limit cone | `S = ∅`; bounded nonempty; `⟨diag(e, 1, e⁻¹)⟩` | `∅`; `{0}`; ray through `(1, 0, −1)`, fixed by `ι` | holds | none |
| 3.3 sign of `τ_C` | finitely many, infinitely many `μ(γ)` in `C` | `−∞`; terms `≥ 1` for `s ≤ 0`, so `τ_C ≥ 0` | `ψ ≥ 0` on `L_Γ ∖ {0}` | none |
| 4.3 Check | `SL₂(ℝ)`, `g = diag(2, 1/2)`, `δ_{⟨g⟩}` | `c_g⟨g⟩ = ⟨g⟩`; `⟨g⟩` not normal | stationary, not invariant | none |
| 4.4 Check | `ℤ` in the `ax + b` group | conjugates `tℤ`; limits `ℝ` (`t → 0`) and `{1}` (`t → ∞`) | holds | none |
| 4.5 both forms (headline) | `H = {1}`; first power outside `U₀` | no compact `C ⊆ G ∖ {1}` meets `{1}`; the power lies in `Ū₀Ū₀ ∖ U₀ ∌ 1` | holds | none |
| 5.2 thickness | `C_n`; tetrahedron boundary; tree of degrees 3, 4 | 2 edges per vertex; 2 triangles per edge; thick, not uniform | holds | none |
| 5.3 type functions | triangle boundary; Bruhat–Tits tree | 3 mutually adjacent vertices, 2 types; `ϖ` shifts `ω(det)` by 2, neighbours by 1 | holds | none |
| 5.4 Coxeter complex | `ℤ/2`; `S = ∅` | two points, empty panel; no vertex, no chamber, `#W = 1` | rank zero excluded | none |
| 5.5 Checks | `T = ℤ`; `P^∨` of `A₂` | fixed point of `−x + n` is `n/2`; `cα^∨ ∈ P^∨` iff `c ∈ ℤ`, index 3 | hold | none |
| 6.1 thin building (headline) | `𝒜 = {Σ(W, S)}` | (B1), (B2) trivial; panels `{w, ws}` | of type `(W, S)`, not thick | none |
| 6.3 strongly transitive | tree; `𝔽_q³` | edge stabilizer transitive on the lines through the edge; `3! = 6` chambers per frame | holds | none |
| 6.4 Davis realization (headline) | `D_∞`; `ℤ/2`; free on 3 involutions | poset edges `<` vertex stars; `{C₁, C₂, whole}`, two edges; cosets `w`, `{w, ws}`, subdivided 3-regular tree | holds | none |
| 7.1 tree Check | `W_aff = {±x + 2n}` | an isometry of `ℝ` keeping the parity of integers is `±x + 2n`; `t − 1` is not | (EB4) needs the type condition | none |
| 7.2 comparison (changed) | `ℝ²`, axes, `p = 0`; walls `(1/2)ℤ`, `p = 1/4` | cones over faces: 4 quadrants, 4 half-axes, `{0}`; chamber boundary only for the quadrants `= wΔ`; `W(1/4)` trivial, only `ℝ` | holds | none |
| 7.2 "every point special when `T = V`" | linear reflection `r`, point `p` | `x ↦ r(x − p) + p` has translation part `p − r(p) ∈ V = T` | holds | none |
| Conventions, rank one | `SL₂(ℝ)/SO(2)` | `B(H, H) = 4 tr(H²) = 2` for `H = diag(1/2, −1/2)`; `d(i, e²i) = 2√2 = √8` | holds | none |
| Planned §5.8 | `u = [[1, 1], [0, 1]]` | `σ₁σ₂ = 1`, `σ₁² + σ₂² = n² + 2`, `σ₁ = (n + √(n² + 4))/2`, `log σ₁/n → 0` | limit `0 = λ(u)` | none |

**Sources read at their locators** (the fifteen sampled targets; nothing was flagged as unverified
by the author). 1.1: Rob03, §1A, p. 7 (lines 281–303: cocycle, continuity, horospheres, horoballs);
Kha26, §2.3, p. 8 (lines 382–385). 1.3: Bis25, p. 24 (lines 897–899); Kha26, §2.1, p. 7 (line 330).
2.2: Kha26, §2.1, p. 7 (lines 325–333). 2.4: Rob03, §1B, pp. 9–10 with Théorème 1.1 (lines 390–439);
Kha26, §2.3, p. 8 (lines 386–390); Sul79, §1, pp. 173–176 with (6) and Theorem 1 (lines 116–225).
2.5: Rob03, §1C, p. 12 (lines 528–536). 3.1: Tso26, §2, p. 3 (lines 102–103); Qui02, §§II.1.1,
II.2.4, II.2.6 (lines 193–208, 509–535, 624–629). 3.2: LWW26, §1, the display before Theorem 1.4
(lines 210–218); Qui02, §II.2.7 with Théorème II.2.6 (lines 637–647); GGKW17, §2.2, p. 14 and
Fact 2.18, p. 17 (lines 639–646, 803–806). 4.3: GL23, §1, p. 2 (line 86); FG23, §§1.3–1.4, 2.3
(lines 67–79, 145–149). 4.4: FG23, §1.2 (lines 55–66). 5.2: EK24, Definition 5.1, p. 21 (lines
1084–1092); Dav08, §18.1, p. 333 (line 13386). 5.3: EK24, Definition 5.8, p. 22 (line 1132). 5.4:
Dav08, Example 5.2.7, p. 68 and Theorem 4.1.6, p. 45 (lines 2877, 2018). 5.5: KL97, §4.1.1, p. 149
(lines 1319–1339). 6.3: EK24, Definition 5.13, p. 22 and Example 5.4 (lines 1147–1151, 1108–1112).
6.4: Dav08, §18.2, p. 336, §7.1, p. 125, §7.2, p. 126, Theorem 18.3.1, p. 338, Proposition 7.3.4
(lines 13476–13484, 5232–5239, 5254, 13559, 5428); OP25, Main Corollary, p. 2 (line 60). Beyond the
sample: Kha26, §3 and §3.1, p. 10 (lines 474–493), Qui02, §II.2.5 and §III.1.2 (lines 544–550,
1251–1261), LWW26, §2.2 (lines 409–426), KL97, §4.1.2 (lines 1356–1389), EK24, Definition 5.2. Every
locator holds; no hypothesis of a source is dropped.

**Library declarations opened at the pins.** Tau Ceti: `TauCeti.busemann`,
`TauCeti.tendsto_busemannApprox`, `TauCeti.lipschitzWith_busemann`
(`TauCeti/Topology/MetricSpace/Busemann.lean`); `TauCeti.IsCATZeroSpace`,
`TauCeti.IsGeodesicSegment.dist_sq_le` (`TauCeti/Topology/MetricSpace/CATZero.lean`);
`TauCeti.UpperHalfPlane.idealBoundary`, `TauCeti.UpperHalfPlane.idealConvexHull`;
`TauCeti.UpperHalfSpace`; `Subgroup.IsLattice`; `PreAbstractSimplicialComplex.IsPure`,
`PreAbstractSimplicialComplex.SimplicialMap`, `orderComplex`, `Realization`,
`barycentricSubdivision`; `CoxeterSystem.parabolic`
(`TauCeti/GroupTheory/Coxeter/Parabolic/Basic.lean`); `TauCeti.TitsSystem`;
`RootPairing.affineWeylGroup`, `RootPairing.Base.affineWeylCoxeterSystem` (under `[P.IsReduced]
[P.IsIrreducible]`), `RootPairing.extendedAffineWeylGroup`. Mathlib: `spectralNorm` (defined for
every `NormedField K`, so the trivially valued Check is expressible; uniqueness under
`IsUltrametricDist`), `spectralRadius`, `exteriorPower.map`, `Projectivization`, `ClosedSubgroup`,
`RealRMK.rieszMeasure`, `UpperHalfPlane.cosh_dist`, `EuclideanGeometry.reflection`,
`InnerProductGeometry.angle`, `MulAction.orbitRel`, `AbstractSimplicialComplex`. All exist.

**Supplier citations resolved now** (on main, or at the head of the pull request that adds the
roadmap). On main: CATZeroSpaces §§1.3, 2.1, 3.1, 3.3, 5.2; CoarseGeometryOfGroupsDictionary §§2.2,
3.2, 3.3, 5.3, 5.4; RealSemisimpleLieGroups §§2.3, 2.4 (with `existsUnique_ad_mem_closedChamber` in
its `Suggested.lean`), 4.4, 5.3, 5.5, 5.6, 5.7; GeometricTopology §7.1; FuchsianOrbifoldsPartII
§§0.1, 0.2; BallQuotientsAndComplexHyperbolicLattices §1.5;
HyperbolicDynamicsAndThermodynamicFormalism §§9.3, 10.4; ProbabilisticAndMetricNumberTheory §4.9a;
ReflectionInvariantTheory §3.1; ReductiveGroupsPartII §§RG2.1.4, RG2.2.1, RG2.2.4; ArithmeticKTheory
§3.2; DistanceRegularGraphsCodesAndPolygons Layer 8; AdelicAlgebraicGroups §3.4;
RandomClosedSetsAndBooleanModels §1.1. At open heads: CATZeroSpacesPartII §§1.1, 2.1, 3.1, 3.3–3.5,
6.5, 12.1–12.3; GromovHyperbolicGroups §§4.1, 4.2; HigherTeichmullerTheoryDictionary Conventions,
§§3.1, 3.2, 4.2, 5.1, 5.2; LatticesInLieGroups §§1.1, 2.1, 2.2; GeometricallyFiniteKleinianGroups
§§3.2, 11.1, 11.2; PolyhedralAndCubicalComplexesDictionary §3.1. Every heading exists with the
subject the README gives it. Each of these open pull requests adds a new roadmap folder, so each is
an admissible supplier.

**The planned additions.** RealSemisimpleLieGroups is on main; its Layer 2 still ends at §2.5 and
its Layer 5 at §5.7, with the headings the plan's two entries name, and its README mentions neither
§2.6 nor §5.8 nor a Jordan decomposition. No roadmap on main or in an open pull request states the
Jordan projection (searched by object: no match). Both statements are at the supplier's generality
(a connected Lie group with semisimple Lie algebra and an Iwasawa datum), both are in Qui02 at the
locators the README gives (§II.2.4 for the decomposition and `λ(g⁻¹) = ι(λ(g))`, §II.2.5 for the
limit formula), the README lists both under RealSemisimpleLieGroups as sections the package adds,
and 3.1 and 3.2 cite them by layer and description. The Layer 5 entry needs only §5.5 and the
Layer 2 entry, so no cycle arises.

**Dependency check.**

```text
candidate: NonpositiveCurvatureAndDiscreteGroupsDictionary is not in the merge order yet; checked as if placed after HigherTeichmullerTheoryDictionary (the intake inserts it when its design is accepted)
depcheck: 108 roadmaps, 498 edges, 0 problem(s)
```

**Section check.**

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: HigherTeichmullerTheoryDictionary (#6376 at 46f2fb3); GromovHyperbolicGroups (#7168 at b78d487); LatticesInLieGroups (#7217 at 6d68aca)
sections: 0 finding(s) against 14af52f3e018 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED or HELD line. Every section has its `*Needs:*` line, Check-only needs
are marked as such, and no line cites another roadmap by a shorthand or a list without signs.

**Duplication audit, by object.** Searched on main and at the open heads for invariant random
subgroups, confined subgroups, the growth indicator, the Busemann cocycle, the
Bowen–Margulis–Sullivan measure, the Jordan projection and the Davis realization. The only match is
the Davis realization of RightAngledArtinGroupsAndSpecialCubeComplexes, a cube complex on the cosets
of clique subgroups of a graph product, a different object from the order complex of spherical
residues of 6.4. The pinned libraries have none of the objects the roadmap owns (the declarations
above are what it builds on, and each is cited, not restated).

Overlap check: read GeometricallyFiniteKleinianGroups, CATZeroSpacesPartII, HigherTeichmullerTheoryDictionary, SurfaceSubgroupsOfHyperbolicThreeManifolds, GromovHyperbolicGroups, CoarseGeometryOfGroupsDictionary, BallQuotientsAndComplexHyperbolicLattices, RealSemisimpleLieGroups; critical exponent, conformal densities and convex core: this roadmap owns the general forms and GeometricallyFiniteKleinianGroups (§§11.1, 11.2, 3.2) the case `ℍ³`, as the Scope section says; attracting fixed points on flag manifolds: HigherTeichmullerTheoryDictionary §4.2, with which 3.1 states its agreement; limit sets, `Hull`, rays, CAT(κ), the cone topology, parabolic points: their suppliers, cited here; the Jordan projection: RealSemisimpleLieGroups, by the two planned sections; nothing else shared.

**Headline statements.** The Summary gives four: the Busemann cocycle of a CAT(0) space with the
max-norm counterexample (1.1), the flow factor of `m_{μ,ν}` (2.6), the two forms of confinement
(4.5), and thin buildings with the apartments of the Davis realization (6.1, 6.4). Each is stated
in its layer with the same hypotheses, and each is in the table. A design has no `Suggested.lean`,
and this lane does not elaborate Lean; which of the four are statable at the pins is for the
package stage.

Downstream use: the Bowen–Margulis–Sullivan measure of a non-elementary geometrically finite group of a rank-one space (board issue 41465; Kha26, §2.3), 10 clauses: rank-one space, normalized metric → Conventions with RealSemisimpleLieGroups §§5.3, 5.5; discrete group → Conventions with CoarseGeometryOfGroupsDictionary §2.2; non-elementary → 2.3 with HigherTeichmullerTheoryDictionary §5.1; geometrically finite → 2.3 with CoarseGeometryOfGroupsDictionary §5.4 on `Λ_Γ`; `δ_Γ` → 2.1; Patterson–Sullivan density → 2.4; the density `e^{δβ}` as a continuous function → 1.1; Hopf coordinates → 2.5; `m` and `m_Γ` → 2.6; normalization when finite → 2.6.

Downstream use: a confined discrete subgroup of a connected centre-free semisimple Lie group (FG23, §1.2), 4 clauses: `Sub(G)` → LatticesInLieGroups §2.2; conjugate limit → 4.4; confined, both forms → 4.5; lattice in a normal factor → `Subgroup.IsLattice` with 4.2.

Downstream use: a thick Euclidean building modelled on `(E, W_aff)` (KL97, §4.1.2; Sta24, Main Theorem), 6 clauses: Euclidean Coxeter complex → 5.5; Hadamard space → Conventions; directions and `D` → 7.1; comparison and Alexandrov angles → CATZeroSpacesPartII §§1.1, 2.1; atlas and EB1–EB4 → 7.1; thick → 7.1.

**Copyright and arrangement.** The layers are three subjects and follow no source. Rob03 and Dav08
are cited most. Rob03's first chapter has three sections (geometry, conformal densities, geodesic
flow); the README uses them in 1.1, in 2.1 and 2.4, and in 2.5 and 2.6, while 1.2, 1.3, 2.2 and 2.3
have no counterpart there, so there is no one-to-one run. Dav08 is used in 5.2, 5.4, 6.1, 6.2 and
6.4 from its Chapters 4, 5, 6, 7 and 18; the order Coxeter complex, building, residues, realization
is forced by the needs lines of 6.1, 6.2 and 6.4. No table, figure or list of a source is reused.
The axioms EB1–EB4 of 7.1 are KL97's four axioms in the README's own words; the definition of 3.3
is the closest passage to a source (LWW26, §2.2, lines 411–418: about a dozen consecutive words
around the formula for `τ_C`), which is a definition that can be written in one way.

Source independence: 26 passages compared with 12 sources (Rob03, Kha26, Sul79, Qui02, LWW26, GGKW17, FG23, EK24, KL97, Dav08, Bis25, Tso26), none shared beyond one-line definitions forced by their formulas (the closest is the definition of `τ_C` in 3.3); largest share Rob03 and Dav08, 13 each of the 93 locators I counted in the layers; contents compared with both: independent.

Research link: the sections are the vocabulary in which Khalil 2026 (exponential mixing), Fraczyk–Gelander 2023 (confined subgroups), Lutsko–Weich–Wolf 2026 (growth indicator and temperedness), Evra–Kaufman 2024 (buildings as expanders), Kleiner–Leeb 1997 and Stadler 2024 (Euclidean buildings) and Osajda–Przytycki 2025 (Davis complexes) state their theorems; README Summary and the sources read.

Scope: mainstream mathematics — headline notions are in Rob03 (Mém. Soc. Math. Fr. 95, 2003), Sul79 and KL97 (Publ. Math. IHÉS 50, 1979; 86, 1997), Qui02 (Comment. Math. Helv. 77, 2002), Dav08 (Princeton University Press, 2008), Kha26, FG23, EK24; the first three verified from the running heads and Numdam files read, the others from the copies read and the filed DOIs.

Filed text: 28 sections compared; departures: none (asymptotic rays and CAT(κ) are carried as citations of CoarseGeometryOfGroupsDictionary §3.2 with CATZeroSpacesPartII §12.1 and of CATZeroSpacesPartII §3.1, under the names those texts have now; the filed wordings of the affine type in 6.1, of `S` in 5.4, 6.1 and 6.4, of the local field in 3.1 and of geometric finiteness in 2.3 and 2.6 stand as corrected by the first round's F05, F08, F04, F01 and F02, as the repair reports record; this round's repair changed no filed statement: the flow invariance of the filed measure `m_{μ,μ}`, the filed definitions of proximality and of Weyl sectors and their filed Checks are as filed).

## Not verifiable

- AB08 and BH99 are recorded as uncertified and were not read; the design cites them by chapter.
  No target rests on them alone: the routes of 1.1, 6.1 and 6.2 are written out and were checked.
- JW24, LR24 and Sta24 appear only in the table of motivating papers; I did not reread their
  locators this round.
- Dav08, §18.1, pp. 329–330 (residues as `J`-connected components) was not reread this round; the
  previous review read §18.1.
- This lane does not elaborate Lean, and a design has no `Suggested.lean`.

## Source issues

- **Error** in Kha26 at §2.3, the sentence after (2.2), printed p. 8: the source says the measure built from two conformal densities of dimensions `s₁`, `s₂` is invariant under the geodesic flow; it should be multiplied by an exponential factor in `(s₂ − s₁)t`, invariant only when the dimensions agree or the measure vanishes; affects nothing; corrected in print at Rob03, §1C, p. 12.
- **Misprint** in FG23 at §1.2, the sentence after Theorem 1.5 (arXiv v3): the source says a conjugate limit of `Λ` is a subgroup of `Γ`, a letter not introduced there; it should be a subgroup of `G`; affects nothing.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5c4df3f780dd0cf0ca4591dfa8049c7d7afd6992", "job": "REV-DESIGN-NonpositiveCurvatureAndDiscreteGroupsDictionary~3", "model": "fable", "supplier_gaps": "add", "worker": "chris-x27"} -->
