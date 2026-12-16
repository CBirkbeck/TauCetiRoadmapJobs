# FIX-DESIGN-HarmonicMapsDictionary~2: repair report

One review: `REV-DESIGN-HarmonicMapsDictionary` (one finding F01, six small corrections C01–C06,
three format notes N01–N03). Each item was checked against the cited texts, the sibling roadmaps on
main and the pinned Tau Ceti. Edited: `packages/HarmonicMapsDictionary/design/README.md` and
`packages/HarmonicMapsDictionary/design/plan.json`. `sources.toml` is unchanged: no new work is
cited and no new text was needed.

## REV-DESIGN-HarmonicMapsDictionary/F01 (P2) — applied

Old → new: Summary 2, "with equality exactly when f is weakly conformal", became "Equality holds
when f is weakly conformal and, if E(f) is finite, only then." The third Check of 3.2 now separates
the two directions, with "almost everywhere" for W^(1,2)_loc. A new negative-control Check: (2x, y)
on all of ℂ.

Evidence: the reviewer's instance is right. In 3.2, weak conformality (a.e.) gives Area = E, and
Area(f; K) = E(f; K) < ∞ forces weak conformality a.e. on K, because e − J f ≥ 0 then has
integral 0. f(x, y) = (2x, y) on ℂ has a = 4, b = 1, c = 0, so
e = 5/2, J f = √(ab − c²) = 2 and Φ = ¼(4 − 1) dz² = ¾ dz² ≠ 0. Both integrals over ℂ are ∞, so
Area = E although f is not conformal. The converse direction needs no finiteness. At the pin,
`TauCeti.parametricAreaOn_eq_mapDirichletEnergyOn_of_ae` (Tau Ceti
`Geometry/Manifold/Riemannian/ParametricArea/Basic.lean`) proves equality from a.e. conformality
with no finiteness hypothesis. `TauCeti.riemannianJacobian_eq_mapDirichletEnergyDensity_iff`
(same file) is the pointwise equality case, and both are `ℝ≥0∞`-valued. These two declarations are
now named in the Check, in the Dependencies of Layer 3 and in the Tau Ceti contract.

Pattern: no other place states the equality case. The 3.3 Check "Area(f̃) ≤ E_ρ(f̃)" claims only
the inequality. The interval Check of 2.3 states an equality case on a compact subinterval, where
the energy is finite. In plan.json, the 3.2 test `area_le_energy` was restated and a test
`area_energy_infinite` added.

## REV-DESIGN-HarmonicMapsDictionary/C01 (small correction) — applied

Old → new: the last Check of 1.3 used the "lifted vertical foliation" and "p is locally 2 Re w". It
now uses the "lifted horizontal foliation" and "p is locally 2 Im w". The density 4 and
E_ρ = 2‖Φ‖ are unchanged.

Evidence: PW26 §3.3 takes the leaf space of the horizontal foliation Hor(Φ), with distance 2d (PW26
line 826–835; (3.4) names Hor(Φ), line 865–867). For Φ = dw² the horizontal leaves are the lines
Im w = const, so the projection is 2 Im w. Its Hopf differential is (∂_w(2 Im w))² dw² = (−i)² dw² =
−Φ, as the reviewer says, while 2 Re w gives +Φ. The plan.json test `leaf_space_projection` was
corrected the same way.

## REV-DESIGN-HarmonicMapsDictionary/C02 (small correction) — applied

Old → new: "Reindexing from 1 instead of 0 would give ind_S = 0 for the disc" became "A list that
omits the eigenvalue 0, so that the disc's list starts 1, 1, 2, …, would give ind_S = 0 for the
disc. The count includes σ_0 = 0, the eigenvalue of the constants."

Evidence: the count #{j : σ_j < 1} of the list 0, 1, 1, 2, 2, … is 1 under any labelling. Only
dropping 0 from the list changes it, to 0. The plan.json test `indexing` was corrected the same way.

## REV-DESIGN-HarmonicMapsDictionary/C03 (small correction) — applied

Old → new: 7.2's "not ±α for a single-valued 1-form α" now reads "…a continuous single-valued
1-form…". 7.2 adds that v, extended by 0 over Z, is a section of T*M/±1 over M (HWZ26 §3.1, p. 7).
7.3's citation of HWZ26 Theorem 5.15 now states π*v = ∇u on R(u) for that extension.

Evidence: 7.2 also notes that the extension is continuous iff |v| extends continuously by 0. 7.3
states the theorem's hypotheses (closed oriented 3-manifold, π₁-equivariant u). Without continuity every v is ±α for a pointwise choice of sign. HWZ26 regards the form as
a section of T*M/{±1} over M (HWZ26 line 314–317, p. 7). Theorem 5.15 compares v with ∇u on all of
R(u) (line 969–970), and R(u) meets the preimage of Z where |∇u| = 0 (line 981). I made one change
to the reviewer's wording. The text claims no continuity theorem in general: it says only that
continuity holds by definition for TW20's notion, consistent with the existing sentence on TW20.
The plan.json 7.2 statement was updated, and Theorem 5.19 added to the 7.3 locator.

## REV-DESIGN-HarmonicMapsDictionary/C04 (small correction) — applied

Old → new: 3.1 "(PW26 §3.2, (3.1), p. 18" became "(PW26 §3.2, the display after (3.1), p. 18".
"The function Hopf(X, Y) of PW26 §3.1" became "… of PW26 §3.2".

Evidence: (3.1) labels the harmonic diffeomorphism. The pull-back display follows it, and the
(2,0)-part and the notation Hopf(X, Y) are introduced in §3.2 (PW26 line 799–806, printed p. 18).
The later "as PW26 §3.1 lists them" is correct (line 788–798) and stays. The plan.json 3.1 locator
was corrected the same way.

## REV-DESIGN-HarmonicMapsDictionary/C05 (small correction) — applied

Old → new: the 7.2 *Needs* line and Layer 7's Dependencies cited "Completed/HopfRinow Layer 2:
injectivity radius". Both now cite "RiemannianGeometry R4.6". The RiemannianGeometry contract gains
"R4.6 (cut locus and injectivity radius)". The HopfRinow contract gives Layer 1 to 1.2 and 2.1, and
Layer 2 to the comparison in 1.2.

Evidence: Completed/HopfRinow says RiemannianGeometry R4.6 owns the cut locus and injectivity
radius. Its Layer 2 is normal neighbourhoods, the Gauss lemma and minimizing geodesics.
RiemannianGeometry R4.6 is item 6 of `### R4.` ("Define inj(p) = sup{r ≥ 0 | exp_p restricts to a
diffeomorphism …}"), on main and at the head of the open meta pull request that touches it.

Pattern: the comparison paragraph of 1.2 ("for ε below the injectivity radius, the geodesic sphere
is the image of εS_x under exp_x") used the same objects with no citation. The contract had
attributed HopfRinow Layer 2 to 1.2, 2.1 and 7.2, but no *Needs* line cited it. The 1.2 *Needs*
line now cites Completed/HopfRinow Layer 2 and RiemannianGeometry R4.6 for that comparison, with a
matching line in Layer 1's Dependencies. 2.1 never used Layer 2, so it is no longer listed. In
plan.json, the 1.2 and 7.2 prerequisites and the supplier lists were updated.

## REV-DESIGN-HarmonicMapsDictionary/C06 (small correction) — applied

Old → new: "HWZ26 writes |∇u| = |df| there while using its constant (16) …" became "HWZ26 uses the
one symbol |∇u| for the square root of its density (16) and for the norm of the two-valued form
∇u = ±df (§5.3, p. 20, and Theorem 5.19 (3)–(4), p. 22)", followed by the √n remark.

Evidence: HWZ26 defines |∇u| := e^(1/2) (line 745, p. 17). It treats ∇u as the two-valued form ±v
in §5.3 (line 965–970, p. 20) and in Theorem 5.19 (3)–(4) (line 1023–1028, p. 22). It displays no
identity |∇u| = |df|.

## REV-DESIGN-HarmonicMapsDictionary/N01 (format note) — applied

Old → new: "the planned addition to CATZeroSpaces Layer 6" (2.3, its *Needs* line, Layer 2's
Dependencies) became "CATZeroSpaces §6.4". The contract entry "**Planned addition, Layer 6 …**"
became "**§6.4 (Layer 6, examples): four-point spaces are CAT(0)**, a section this roadmap adds…",
with the inequality still written out. "No roadmap consumes these definitions yet." was deleted.

Evidence: CATZeroSpaces Layer 6 on main ends at `### 6.3 The positive definite cone`. Its README
names no 6.4, and no board package or open pull request adds a 6.4 there. The ContinuumRandomTrees
§1.3 citation for the four-point condition stays where 2.3 uses it. The addition unit itself
carries the inequality written out, as the reviewer advises against a loop (ContinuumRandomTrees
already cites CATZeroSpaces Layer 1). The plan.json summary, the CATZeroSpaces supplier entry and
the gap's `detail` now name §6.4. The gap `four-point-cat-zero` stays in plan.json `gaps`, since
the package stage turns it into `additions.json`.

## REV-DESIGN-HarmonicMapsDictionary/N02 (format note) — applied differently

Old → new: the 4.1 Check "For N = ℝ^L, Q_u(v) = ∫|dv|² ≥ 0" (outside 4.1's compact N) became a
Check on the flat circle. With du = j·iu and v = w·iu, |dv|² = |dw|² + w²|j|², the
second-fundamental-form term is |j|²w², and Q_u(v) = ∫|dw|². The same holds factorwise for a flat
torus (S¹)^L ⊂ ℝ^(2L).

Why differently: for a flat torus in ℝ^(2L) the value is not ∫|dv|², because its second fundamental
form is nonzero. The extrinsic term exactly cancels the normal part of dv, leaving ∫|∇v|² = ∫|dw|².
So the reviewer's flat torus is used, with the correct value. The alternative "formally, for a
totally geodesic N" is empty: a compact totally geodesic submanifold of ℝ^L is a point. The
plan.json test `flat_target` of 4.1 was replaced by `flat_circle`.

## REV-DESIGN-HarmonicMapsDictionary/N03 (format note) — applied

Old → new: 1.2 gains a Check. For the open unit disc, Ω_ε = {|x| < 1 − ε}. A φ ∈ C_c(Ω) with
support in {|x| ≤ r} lies in Ω_ε once ε < 1 − r, so the truncation e_ε = 0 off Ω_ε does not change
ℰ. A plan.json test `incomplete_disc` was added.

## Checks run

- Dependency check (`gate --candidate … --only HarmonicMapsDictionary`), after the edits:

  ```
  candidate: HarmonicMapsDictionary is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary (the intake inserts it when its design is accepted)
  depcheck: 36 roadmaps, 140 edges, 0 problem(s)
  ```

  It shows no UPWARD and no CYCLE line. The output before the edits was the same.
- Plan validation (`lanes.design.validate_plan`): `[]`. Summary: "design of HarmonicMapsDictionary:
  7 layers, 20 targets, 99 tests, 1 gap (1 for suppliers)" (97 tests before; the two new ones are
  `incomplete_disc` and `area_energy_infinite`).
- `roadmaps resolve` on the README lists one lead: "358: CATZeroSpaces §6.4: CATZeroSpaces has no
  6.4". This is expected. §6.4 is the id of this roadmap's supplier addition (gap
  `four-point-cat-zero`), the next free id in CATZeroSpaces Layer 6, and the package stage writes
  it as `additions/four-point-cat-zero.md`. No Lean name was reported.
- `Suggested.lean`: a design has none, so no elaboration and no `#check` comparison were run.
- Lines over 100 characters: none among the changed lines (six pre-existing ones are untouched).

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | Completed/HopfRinow Layer 1 | yes | yes | geodesic flow and exponential map |
| 1.2 | Completed/HopfRinow Layer 2 | yes | yes | normal neighbourhoods, local logarithm, Gauss lemma, for the HWZ26 comparison |
| 1.2 | RiemannianGeometry R4.6 | yes | yes | inj(p) as a supremum of normal radii, uniqueness below it |
| 1.2 | DifferentialGeometry Layer 3 | yes | yes | flows (unchanged) |
| 2.3 | CATZeroSpaces §1.1, §3.3 | yes | yes | CN midpoint form; 1-Lipschitz projection remark |
| 2.3 | CATZeroSpaces §6.4 | no: supplier addition | stated in the contract entry | next free id of Layer 6; package writes the unit |
| 2.3 | ContinuumRandomTrees §1.1, §1.3 | yes | yes | real trees; the four-point condition |
| 3.1 | PseudoholomorphicCurveAnalysis §2.4 | yes | yes | isothermal coordinates (only the PW26 locator changed) |
| 3.1 | TeichmullerGeometry §0.1, §0.4, §4.5 | yes | yes | unchanged citations |
| 3.2 | SobolevMapsBetweenManifolds §10.1, §10.4; DifferentialGeometry 12.4 | yes | yes | unchanged citations; only Checks changed |
| 4.1 | RiemannianGeometry R3, R5a; SobolevMapsBetweenManifolds §9.2, §10.1 | yes | yes | unchanged citations; only a Check changed |
| 5.2 | RiemannianGeometry R5c, R5e | yes | yes | unchanged citations; only a Check changed |
| 7.2 | RiemannianGeometry R4.6 | yes | yes | replaces Completed/HopfRinow Layer 2 |
| 7.3 | ContinuumRandomTrees §1.1 | yes | yes | unchanged |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Summary 2 / 3.2 equality case | (2x, y) on ℂ; (2x, y) on the unit square; the inclusion of [0,2]×[0,1]; the identity of ℂ; a constant | ℂ: J = 2, e = 5/2, Area = E = ∞, Φ = ¾ dz². Square: Area 2 < E 5/2. Inclusion: Area = E = 2, Φ = 0. Identity of ℂ: J = e = 1, Area = E = ∞, Φ = 0. Constant: all 0 | old "iff" false on (2x, y) on ℂ; new text holds on all five | F01 |
| 3.2 pointwise "equality iff a = b, c = 0" | (a, b, c) = (4, 1, 0), (1, 1, 0), (1, 1, 1) | √4 = 2 < 5/2; 1 = 1; √0 = 0 < 1 | holds; the rank-one case f_x = f_y is strict | none |
| 1.3 leaf-space Check | Φ = dw², v = 2 Im w and 2 Re w | v_w = −i, Φ(v) = −dw²; v_w = 1, Φ(v) = +dw²; both have abs(dv)² = 4 and E = ½·4·‖Φ‖ = 2‖Φ‖ | value unchanged; map now PW26's | C01 |
| 1.2 truncation Check | open disc with x = 0.5, ε = 0.4 and ε = 0.6; φ with support radius 0.8; Ω = ℝⁿ | 0.9 < 1, so x ∈ Ω_ε; 1.1 > 1, so x ∉ Ω_ε; ε < 0.2 suffices; on ℝⁿ, Ω_ε = Ω | holds | N03 |
| 4.1 flat-circle Check | identity S¹ → S¹, v = iu (w = 1); v = cos θ · iu | extrinsic ∫(1 − 1) = 0 = ∫abs(dw)²; extrinsic ∫(sin²θ + cos²θ − cos²θ) = π = ∫sin²θ | both forms agree | N02 |
| 5.2 indexing Check | disc list 0,1,1,2,2; relabelled from 1 with 0 kept; list without 0 | counts below 1: 1, 1, 0 | only omitting 0 changes the count | C02 |
| 7.2 non-trivial | ±dy on the flat Klein bottle; ±dx on the torus; pointwise sign choice | holonomy −1, no continuous α: non-trivial; α = dx: trivial; without "continuous" every v is ±α | "continuous" needed | C03 |
| 7.2 extension by 0 | ±d Re z^(3/2) on ℂ × ℝ; a harmonic 1-form with a zero | abs(v) = (3/2)abs(z)^(1/2) → 0 at Z; abs(α(y)) ≤ C dist(y, x) → 0 | extension continuous in both | C03 |
| 7.3 comparison on R(u) ∩ preimage of Z | u = ι ∘ f, f = x² − y² on ℝ³ into a line; the tripod | every point regular, abs(∇u) = 0 on {x = y = 0}, so R(u) meets the zero set and ∇u = 0 = v there; tripod abs(∇u)² = abs(z), zero set {0} = S(u) | needs v = 0 on Z, which the extension gives | C03 |
| 7.3 HWZ26 normalisation | n = 1, 2, 3 | HWZ26 density abs(df)²/n: abs(df)², abs(df)²/2, abs(df)²/3; with c_n: c_n ω_(n−1)/n = 1 | the readings agree only for n = 1 or with c_n | C06 |
| 7.2 (iii) radius (R4.6) | unit circle; ℝⁿ | inj = π, so r < min(1, π) = 1; inj = ∞, so r < 1 | R4.6 supplies inj | C05 |
| CATZeroSpaces §6.4 route | tripod with legs of length 1 (x, y, z leaf ends, m = centre); circle of length 2π | c = 2, a = b = 2, d(z, m) = 1 = max(a, b) − c/2; CN 1 ≤ 4 − 1 = 3; the circle fails the four-point condition and is not CAT(0) | holds | N01 |

## Ownership and overlaps

- This round introduces no new construction. The supplier addition (four-point geodesic
  pseudometric spaces are CAT(0)) was re-checked. CATZeroSpaces on main has it only as a remark in
  the Examples of Layer 1. `roadmaps grep` finds it in no open roadmap pull request. Tau Ceti at the
  pin has the four-point condition only for Λ-trees (`TauCeti.LambdaMetric.isTree_iff_four_point`,
  `GroupTheory/LambdaTree/GromovProduct.lean`), and no file mentioning `TauCeti.IsCATZeroSpace`
  derives it. No board package adds anything to CATZeroSpaces.
- The overlap report lists no open pull request that changes this roadmap and no dropped id.
  The open meta pull request that touches every roadmap keeps RiemannianGeometry R4.6.

## For the maintainer

- The README now cites CATZeroSpaces §6.4. The package stage must write the addition with id 6.4
  (CATZeroSpaces, layer "Layer 6: examples", title "Four-point spaces are CAT(0)"). Its unit
  carries the four-point inequality written out, not a citation of ContinuumRandomTrees §1.3,
  because ContinuumRandomTrees already cites CATZeroSpaces Layer 1.
- RiemannianGeometry R4.6 joins the supplier list (RiemannianGeometry was already a supplier). The
  edge count is unchanged.
- No name another roadmap cites has changed. No other roadmap cites this one yet.
