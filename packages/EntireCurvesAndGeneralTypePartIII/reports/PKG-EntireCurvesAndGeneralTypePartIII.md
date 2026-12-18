# PKG-EntireCurvesAndGeneralTypePartIII

Package of the accepted design of EntireCurvesAndGeneralTypePartIII (review REV-DESIGN~3, accepted, 0 findings; its three non-blocking notes C01, N01, N02 are applied). Deliverables: `packages/EntireCurvesAndGeneralTypePartIII/README.md` (803 lines), `Suggested.lean` (374 lines), `metadata.toml` (`topic = "math.CV"`, as EntireCurvesAndGeneralTypePartII), `sources.toml`, `additions.json` (`{"additions": []}`: the plan has no `gaps` entry and no supplier statement was found missing). `design/plan.json` is unchanged.

## Headline theorems

| headline | status | Lean name |
|---|---|---|
| (4) for w of class P on an open Ω ⊆ ℂ^n, plurisubharmonic in viscosity form iff plurisubharmonic in disc form | stated | `isPshViscosity_iff_isPshDisc` |
| (58) the viscosity bound of the envelope: φ_min,δ finite on χ(U), the weight Φ_(δ,φ_min,δ)(χ, F_χ) − (1 + δ) log abs(g)² of class P on U and det ≥ c > 0 in the viscosity sense on a polydisc about each point | stated | `Cone.envelope_viscosity_bound` |
| (19) peak functions with Gaussian decay, C depending on n, l, Λ only | stated | `exists_peak_function` |
| (21) the bump property of a bounded weight of class P with det ≥ c > 0 in the viscosity sense on a polydisc | stated | `hasBumpProperty_of_detGeViscosity` |
| (29) at least C·τ·m^n linearly independent polynomials with growth bounds on the points of branched-cover data | stated | `BranchedCoverData.exists_linearIndependent_growth` |

Every headline is statable at the pins; nothing is listed as not statable. The other deep statements ((6), (9), (10), (14)–(16), (25)–(28)) are steps toward these five and stay README targets. The definitions in the file are only those the five statements use: `polydisc`, `IsClassP`, `DetGeAt`, `DetGeViscosity`, `Cone.envelopeWeight`, `IsPshDisc`, `IsPshViscosity`, `dbarNormSq`, `HasBumpProperty`, `BranchedCoverData.HasLocalDetBounds`, and the carriers restated from the earlier parts (EntireCurvesAndGeneralType §§4.1–4.5 and §6.1, EntireCurvesAndGeneralTypePartII §8.2): `Cone` with `Cone.pts`, `Cone.IsTangent`, `Cone.IsFrame`, `fsLength`, `gramDet`, `lev`, `hermForm`, `Cone.IsCurvatureField`, `IsScaleInvariant`, `omega`, `potential`, `frameOf`, `Cone.IsSupersolutionAt`, `Cone.IsSupersolution`, `Cone.phiMin`, `BranchedCoverData`, `evalAt`, `BranchedCoverData.pts`, `BranchedCoverData.IsBranch`, `BranchedCoverData.quotNormSq`. The cone carriers have the bodies of the EntireCurvesAndGeneralTypePartII package, so the two files agree; the base roadmap has no package yet. No sorry'd data, no `set_option`, no `example`.

## Corrections to the design (what was changed and why)

1. **C01 (review note), Layer 14 Examples.** The bullet said (15) and (16) are used in Layer 15; neither is. It now says that the route of (19) applies SingularHermitianMetricsAndL2Methods §3.8 on B(0, R) and that (16) is used in (25).
2. **N01 (review note), (10).** The route covered n ≥ 1 only. A clause now settles n = 0: ℂ^0 is a point of measure 1, B(0, 1) = {0}, and the statement is e^(−k(0)) ≤ e^κ.
3. **N02 (review note), boundary on subharmonic functions.** It now names `TauCeti.SubharmonicOn` (continuous functions with the local ball sub-mean-value inequality) and says (6) concerns upper semicontinuous functions, which that notion does not cover. The declaration is also listed for comparison under From Tau Ceti.
4. **Conventions, measure.** The design cited `EuclideanSpace.volume_preserving_symm_measurableEquiv_toLp`, which is about `EuclideanSpace ℝ ι` and `ι → ℝ` only (Mathlib/MeasureTheory/Measure/Haar/InnerProductSpace.lean:127). It now cites `measureSpaceOfInnerProductSpace` (the instance that `EuclideanSpace ℂ (Fin n)` gets, checked by `#synth`) and `OrthonormalBasis.volume_parallelepiped`, with the unit-cube argument for agreement with the product measure on `Fin n → ℂ`.
5. **Layer 15 Example, self-consistency.** The grid of spacing 2(Am)^(−1/2) carried closed supports of radius (Am)^(−1/2), so neighbouring supports touched, against the disjointness of 15.4(a). The spacing is now 3(Am)^(−1/2), and the count stays of order A·m (about πAm/9 in the unit disc).
6. **15.4(a).** The supports are now "(closed) supports", as the Lean `tsupport` and the development have it.
7. **(21).** "b ≥ 0" became "|w| ≤ b there for some b": the hypothesis already forces b ≥ 0 on the nonempty polydisc.
8. **12.1(a).** Class P is now stated on a topological space, matching the generality of `IsClassP`.
9. **13.1(a), (b).** The disc form now includes class P in the definition, as its opening sentence presupposed. Both definitions are stated for any Ω and used on open Ω, matching `IsPshDisc` and `IsPshViscosity`.
10. **New owner, and new needs line.**
    - FiniteDifferenceStabilityAndMethodOfLines §8.1 (on main) is now cited as the owner of general second-order viscosity subsolutions; see the duplication sweep.
    - 13.1(a)–(b) gained a needs line: 12.1(a), 12.1(c), 12.2(d), FiniteDifferenceStabilityAndMethodOfLines §8.1, Tau Ceti `TauCeti.leviForm`, Mathlib `Real.circleAverage`, `IsLocalMax`.
11. **Sources.** The Sources convention and the manifest note now say that the notation pts and the structure name `Cone` are the development's, as in EntireCurvesAndGeneralTypePartII.
12. **Lean names in the README.** A "Formal statements" convention lists every declaration. Each stated or defined section ends with "Lean: `…`". The Summary has no Lean names and no locators.

## What the README could not support

Nothing was cut. Two points could not be verified:
- EntireCurvesAndGeneralType, the base of the family, is still a board design: it is not on main, not in an open pull request and not in the merge order. Its sections were read in its latest text, the unsubmitted output of FIX-DESIGN~2. That text has the labels cited here: §§3.1(b), 3.2(c), 3.3(d), 4.1–4.6(f), 6.1, 6.2(a)(i)–(iii), 6.2(b).
- EntireCurvesAndGeneralTypePartII was read at its latest package text (after FIX-RT~1). Its §§8.2(a), 8.2(b), 8.2(e) and 8.3 (43)(i), (iii), (iv) have the cited content.
- `roadmaps resolve` reports exactly these two roadmaps as found nowhere, which is expected.

## Notions moved down from later roadmaps

None. EntireCurvesAndGeneralTypePartIV is a consumer only (Downstream consumers).

## Duplication sweep (by object) and removals

**Removals: none.** No definition or theorem of the design is stated elsewhere.

| object | searched | finding | action |
|---|---|---|---|
| viscosity subsolutions (12.1(c), 13.1(b), hypothesis of (6)) | `roadmaps grep` "viscosity" over main and 416 open heads; Tau Ceti | FiniteDifferenceStabilityAndMethodOfLines §8.1 (main) defines `IsViscositySubsolutionOn F K u` for every second-order F; our notions are its subsolutions of particular degenerate elliptic operators (verified: F_c is nonincreasing in the Hessian; on open K a local maximum relative to K is a local maximum) | kept the particular equations here; identification bullets in 12.1(c) and 13.1(b), a sentence at (6), boundary paragraph, needs lines, Dependencies, and a new `### From TauCetiRoadmap.FiniteDifferenceStabilityAndMethodOfLines` |
| class P, det ≥ c, psh in disc/viscosity form, circled mollifiers, bump property | Tau Ceti (`Pseudoconvex.lean` has only `IsStrictlyPlurisubharmonicAt`), Mathlib, roadmaps ("bump property": no match) | none elsewhere | owned here |
| usc subharmonic functions | PDE §3.2a, CapacityAndFinePotentialTheory (uses PDE §3.2a, excludes viscosity), `TauCeti.SubharmonicOn` (continuous) | (6) is the viscosity-to-sphere-mean direction, owned nowhere else | N02 boundary added |
| L² existence for ∂̄ ((14)–(16)) | SingularHermitianMetricsAndL2Methods §§3.1, 3.8, 3.8a; Tau Ceti `Wirtinger/Polydisc.lean` | §3.8a is a second-weight (Donnelly–Fefferman/Berndtsson) estimate on pseudoconvex sets, not the cut-off theorem (14) on arbitrary open sets; Tau Ceti's `TauCeti.exists_contDiffOn_delBarCoeff_eq_of_polydisc` is the smooth Dolbeault–Grothendieck lemma without estimates | two boundary sentences added |
| Weyl's lemma for ∂̄ in n variables (13) | Tau Ceti `Wirtinger/Weyl.lean` | one variable only (`TauCeti.HasWeakConjWirtingerDerivOn.exists_differentiableOn_ae_eq`) | kept |
| polynomial growth implies polynomial in several variables (26) | Mathlib, Tau Ceti | only Mathlib's one-variable `Differentiable.exists_eq_polynomial_eval_of_isBigO_pow` | kept |
| peak functions (19) | roadmaps "peak function", "peak section" | SingularHermitianMetricsAndL2Methods §9.1 (Kähler manifolds, already a boundary); ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties item (f), a peak function on a big cell of a Shimura variety, a different object | kept |

Ownership against open pull requests was checked with `roadmaps grep`/`roadmaps show` over all 416 open heads of the index (the 45 sibling roadmaps of `scratch/open-pull-requests.md` included). The closest by vocabulary (SingularHermitianMetricsAndL2Methods, ComplexHessianEquations, HamiltonJacobiAndConservationLaws, OptimalControlAndHamiltonJacobi, PDE) own nothing that this roadmap owns. The overlap report lists no open pull request that changes this roadmap and no dropped id.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 12.1(c) | FiniteDifferenceStabilityAndMethodOfLines §8.1 | yes (main, README §8.1 and `IsViscositySubsolutionOn` in its Suggested.lean) | yes | subsolution of F(x, u, Du, D²u) = 0 relative to K, smooth test functions, `IsLocalMaxOn`, F evaluated on `fderiv ℝ (fderiv ℝ φ) x₀` |
| 13.1(b) | FiniteDifferenceStabilityAndMethodOfLines §8.1 | yes | yes | same, operator 0 or 1 by the sign of the Levi part |
| (6) | FiniteDifferenceStabilityAndMethodOfLines §8.1 | yes | yes | its Poisson example F = −Δu − f, here f = 0 |
| Layer 14 Examples | SingularHermitianMetricsAndL2Methods §3.8 | yes (main, nested under RiemannHypothesisForDirichletLFunctions) | yes | pseudoconvex Ω, C² psh weight, datum measured by the Levi form |
| Scope (boundary) | SingularHermitianMetricsAndL2Methods §3.8a | yes | yes | least-norm solution against a second weight of bounded gradient |
| (10) | SingularHermitianMetricsAndL2Methods §1.2 | yes | yes | uniform statement, n ≥ 1, Euclidean balls B(0,1), B(0,2) |

## Elaboration

`lake env lean` on `Suggested.lean` (run from the content checkout, at the pins): exactly **5** warnings `declaration uses 'sorry'`, one per headline, no other message. Imports: 13 explicit modules (11 Mathlib, 2 Tau Ceti), chosen from `#min_imports` output: its suggestions `Mathlib.Analysis.CStarAlgebra.Module.Constructions`, `Mathlib.Order.CompletePartialOrder`, `Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic` and `Mathlib.Topology.Separation.CompletelyRegular` were replaced by the modules that carry what the file uses (`Data.EReal.Basic`, `Topology.Semicontinuity.Basic`, `MeasureTheory.Measure.Haar.InnerProductSpace`, `Analysis.InnerProductSpace.PiL2`, `Algebra.Polynomial.Derivative`, `LinearAlgebra.Matrix.PosDef`, `RingTheory.MvPolynomial.Homogeneous`), and the file elaborates with that header. Both Tau Ceti oleans existed; nothing was built.

**Signature check.** I put `#check @name` for all 36 declarations in one scratch file and elaborated it once. Every elaborated type carries its hypotheses explicitly:
- the cone, curvature field and supersolution bound of (58);
- class P, the bound |w| ≤ b and det ≥ c of (21);
- the local determinant bounds and the growth hypothesis of (29);
- `1 ≤ n` wherever the README asks for it.

No section `variable` beyond the implicit `{N n : ℕ}` exists, so none could be dropped. The casts are as intended: `C * τ * ↑m ^ n ≤ ↑k`, `⌈↑m * (a + τ)⌉₊`, `↑b * Real.log …`. Nothing changed after the check.

**Library names.**
- `roadmaps resolve` checks no names outside the roadmaps on this host, so I checked them myself.
- 55 Mathlib/Tau Ceti names of the README elaborate under `#check @` at the pins.
- The other 5 sit in Tau Ceti modules without object files, so I read them in source at the pin: `TauCeti.toMatrix₂_leviForm`, `TauCeti.HasWeakConjWirtingerDerivOn.exists_differentiableOn_ae_eq`, `TauCeti.exists_analyticOnNhd_eqOn_sdiff_setOf_forall_eq_zero`, `TauCeti.IsMongeAmpereViscositySolution`, `TauCeti.exists_contDiffOn_delBarCoeff_eq_of_polydisc`.

## Adversarial pass (statements written or changed in this package)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, λ = volume of `EuclideanSpace ℂ (Fin n)` | n = 1 unit disc; n = 0 | real orthonormal basis (1, i): unit square has measure 1; λ(B(0,1)) = π = (π·1²)^1; n = 0: Dirac measure, λ(point) = 1 = (πs²)^0 | holds | lemma citation replaced |
| 12.1(a) on a topological space | w = log abs(x) off 0, w(0) = 0, on ℝ; indicator of [0, ∞) | first: limsup at 0 is −∞ ≤ 0 (usc) but not bounded below near 0, so not class P; second: usc, bounded, class P | holds | generality aligned with `IsClassP` |
| 12.1(c), reading by FiniteDifferenceStabilityAndMethodOfLines §8.1 | n = 1, c = 1; Hessians diag(4,0), diag(4,4), 0 of ℝ² | Lev = 1, 2, 0; F_c = 0, 0, 1; diag(0,0) ≤ diag(4,0) and F_c(0) = 1 ≥ F_c(diag(4,0)) = 0 | F_c degenerate elliptic, subsolutions = det ≥ c | bullet added |
| 13.1(b), same reading | Hessians of x² − y² and −x² | Lev = (2 − 2)/4 = 0 gives F = 0; Lev = −2/4 gives F = 1 | holds | bullet added |
| (6), hypothesis as a subsolution of −Δu = 0 | w = abs(x), w = −abs(x) on (−1, 1) | abs(x): no test function from above at 0, Δ = 0 elsewhere: subsolution; −abs(x): φ = −Kx² touches, −φ″(0) = 2K > 0: not one (as in that roadmap's own Check) | holds | sentence added |
| (10), n = 0 | ℂ^0, k(0) ≥ −κ | ∫ over B(0,1) = {0} of e^(−k) = e^(−k(0)) ≤ e^κ | holds with C = e^κ | N01 clause |
| Layer 14 Examples | uses of (15), (16) in Layers 15–16 | (15): no route uses it; (16): step 4 of (25); (19) step 2 uses SingularHermitianMetricsAndL2Methods §3.8 | bullet was wrong | C01 repair |
| Layer 15 Example | grid spacing 2ρ and 3ρ, ρ = (Am)^(−1/2) | 2ρ: closed discs of radius ρ meet at one point; 3ρ: gap ρ; count ≈ π/(9ρ²) = πAm/9; support check τm·abs(z − y)² ≤ τ/A ≤ 1 for τ ≤ A | 2ρ contradicted disjointness | spacing 3ρ |
| 15.4(a), closed supports | route of (21); route of (27) | (21): supports in B̄(y_i, Rs/2) inside the disjoint B(y_i, Rs); (27): disjoint supports make the ∂̄g_i orthogonal | holds | wording |
| (21), b | r > 0 | B(y_0, r) nonempty, so abs(w(y_0)) ≤ b gives b ≥ 0 | equivalent | "b ≥ 0" dropped |
| (4), Lean | n = 0; n = 1 with w = −abs(z) and w = abs(z) | n = 0: lev ψ 0 0 = 0 and the mean of a constant, so both sides hold; −abs(z): disc mean at 0 is −1 < 0, and ψ = −K·abs(z)² touches with Lev = −K, so both sides fail; abs(z): both hold | iff holds in each | none |
| (58), Lean | ℂ² as a cone with no equations, K = 0, δ = 3, χ(t) = (1, t), g = 1 | every supersolution is > 0 (at its minimum Lev ≥ 0 gives 1 < e^φmin), so D = 0; phiMin ≡ 0; w(t) = 4·log 1 + log(1 + abs(t)²); Lev w = (1 + abs(t)²)^(−2) ≥ c = 1/(2(1 + abs(t)²)²) | holds | none |
| (19), Lean | n = 1, v = l·abs(z)², R = 3 | h = c with c² = l/(π(1 − e^(−l))): integral 1; c²e^(−l·abs(y)²) ≤ c²e^(−(l/8)abs(y)²); C does not involve R | holds | none |
| (21), Lean | w = abs(z)², c = 1; w = 0 | Lev = 1 ≥ 1, bump property by the Layer 15 Example; w = 0: ψ = 0 touches with Lev 0 < c, and 15.4(a)'s Check gives C < 4/j² ≈ 0.69 | consistent | none |
| 15.4(a), Lean, C = 0 | k = 0 | 0 ≤ 0, empty family | vacuous, as the README's [0, ∞] reading | none |
| (29), Lean | trivial cover P = t, Δ = 1 (1 = 0·t + 1·∂_t t), n = 1, N = e = b = 0, w = ℓ | `quotNormSq` = 1, log 1 = 0; S = ξ^j, j ≤ ⌈m(1 + τ)⌉: abs(ξ)^(2j) ≤ (1 + abs(ξ)²)^j; count ⌈m(1 + τ)⌉ + 1 ≥ Cτm for τ ≤ 1/C | holds | none |
| (29), Lean, a = b = 0 | trivial cover | w∘β psh and ≤ A on ℂ^n, hence constant, with det ≥ c > 0 nowhere | hypothesis unsatisfiable, vacuous | none |
| `BranchedCoverData` | P = t² − ξ, Δ = 4ξ | 4ξ = −4(t² − ξ) + 2t·2t, so `exists_eq` with a = −4, b = 2t | holds | none |
| `polydisc`, n = 0 | s = 1, s = 0 | ‖·‖ on `Fin 0 → ℂ` is 0: s = 1 gives the point, s = 0 gives ∅ | as B(y, s) | none |
| `IsPshDisc` with class P built in | 13.1(e), (5), 16.1(b)(i) | C² functions are continuous, hence class P; (5) needs the boundedness on compacts; 16.1(b)(i) repeats class P harmlessly | consistent | 13.1(a) wording |

## Dependency check

    depcheck: 44 roadmaps, 151 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. The design had 43 roadmaps and 145 edges; the new supplier FiniteDifferenceStabilityAndMethodOfLines (main) adds the difference.

## Other checks

- **Full gate on a scratch copy** of the three roadmap files: every check 0 (`readme-ids-missing=0`, `latex=0`, `tex=0`, `statement-hygiene=0`, `imports=0`, `metadata=0`, `layer-ids=0`, `depcheck=0`, …). The one failure is `git=1`, "not a git repository", an artefact of the scratch copy.
- **Reference reader** (the content repository's `gen_umbrella` `Tree.refs` on a scratch tree with main's READMEs, the base and Part II texts): 0 unresolved references; citations per roadmap are EntireCurvesAndGeneralType 95, EntireCurvesAndGeneralTypePartII 24, SingularHermitianMetricsAndL2Methods 41, FiniteDifferenceStabilityAndMethodOfLines 9, PDE 7, ComplexKahlerGeometry 1, PseudoholomorphicCurveAnalysis 1. Every own edge points to an earlier or the same section; there is no forward edge.
- **Worker checks:** `board.file_problems` gives 0 problems on the deliverables; `additions.package_problems` gives 0 problems.
- **Process residue:** none (searched for process words and pull-request numbers). The README has no tables.
- **Sources:** no new source, no text requested, no `needs-references.toml`. The AAC26 manifest note was adjusted, and its field stays under 1000 characters.
- **Untrusted text:** nothing suspicious in the review, the reports or the fetched texts.
