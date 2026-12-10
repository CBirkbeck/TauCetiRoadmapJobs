# Review of KloostermanMomentsAndPotentialAutomorphy (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 15 changed lines since `88b1f7a`. The change replaces the declared gap for the lattice-point projective embedding of the signed-permutation toric scheme with a citation of AnalyticToricGeometryPartII §0.11, which this pull request adds. I checked that §0.11 states the closed immersion over every commutative ring at the generality §6.1 uses, that its sign convention for `D_P` gives the support values of §6.1 on `P₁` and `P₂`, and that §§6.2, 7.1 and 11.3, which rest on that projectivity, are still supplied. There is no finding. There are three small corrections, none blocking: one on the changed *Needs* line, and two on untouched text (the six supplier gaps inherited from `main`, and one gap contract that is false as written). There are no format notes, and nothing is left for a human to decide.

## C01 — §6.1 applies §0.11 to the normal fan as AnalyticToricGeometryPartII §0.8 defines it, but neither its *Needs* line nor the contract list names §0.8

The hypothesis of §0.11 is that the normal fan `Σ_P` of §0.8 is regular, and §0.8 defines it through `h_P(v) = min_{u ∈ P}⟨u, v⟩`. §6.1 instead proves that `Σ_k` is the normal fan of `P_k` using the maximum, and adds that minima give the same fan because `P_k = −P_k`. That remark is exactly the identification with §0.8's `Σ_{P_k}` and `D_{P_k}`: on a ray with `j` nonzero entries, `−h_min = h_max = j(2k − j + 1)/2`. A reader who follows the *Needs* line of §6.1 (line 1427), or the list under "From TauCetiRoadmap.AnalyticToricGeometryPartII" (line 2934), does not find the section that defines this object. Adding "§0.8 (normal fans of lattice polytopes)" to both places would make the dependency explicit.

## C02 — Untouched text: six supplier gaps inherited from `main` are still declared in README.md

In each case a statement of this roadmap rests on a contract that no supplier states:

- gap:toric-exponential-sum-hodge-bound and gap:toric-exponential-sum-ordinarity are used in §1.7 (lines 532–560), with contracts on PadicDifferentialEquationsAndRigidCohomology Layer RD.6 (lines 2810, 2823).
- gap:irregular-stationary-phase is used in §§4.1 and 5.4, with a contract on MixedHodgeModulesAndIrregularHodgeTheory §9.5 (line 2876).
- gap:nori-weight-filtration is used in §§4.4 and 7.4, with a contract on MotivesAndAlgebraicCycles Layer 5 (line 2958).
- gap:higher-thickness-picard-lefschetz is used in §9.1, with a contract on PadicDifferentialEquationsAndRigidCohomology §RD.7.20 (line 2804).
- gap:orthogonal-motive-root-number is used in §11.3, with a contract on MotivesAndAlgebraicCycles §2.7 (line 2963).

The repair, for a separate pull request: state each one in its supplier as a new section at the end of the named layer and cite it from here, or state it in this roadmap if it is special to this roadmap.

## C03 — Untouched text: the contract of gap:irregular-stationary-phase is false as written, because a formal part at `∞` of slope strictly between 0 and 1 makes the transform singular at `τ = 0`

The contract (README.md, line 2876) allows "parts of slope different from one" beside the factors `E^{c_i t} ⊗ R_i`, and asserts that the inverse transform is smooth away from the `c_i`. The local Fourier transform from `∞` to `0` sends a part of slope `s < 1` to a part of slope `s/(1 − s)` at `0`. For a counterexample, take `π(x) = x²` and `M = π_+E^x ⊕ E^t`. At `∞`, `π_+E^x` has the factors `e^{±t^{1/2}}`, of slope `1/2`. The phase `tτ + t^{1/2}` has its critical point at `t^{1/2} = −1/(2τ)`, with critical value `−1/(4τ)`. So the transform has the irregular factor `E^{−1/(4τ)}` at `τ = 0`, while the only `c_i` is `1`.

The roadmap uses this contract on §5.2's decomposition `⊕_j E^{2(2j−k)t} ⊗ L_{−1}^{⊗k}`, which has only slope-one factors and, for even `k`, one regular factor. Requiring the extra parts to have slope greater than one (or dropping that clause) therefore keeps every use. The pull request's description makes the same observation where it explains why this gap stays open.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §6.1: `X_k → ℙ^{N_k}_ℤ` closed immersion by `χ^u`, `u ∈ P_k ∩ ℤ^k` (now via §0.11) | `k = 1`, `P₁ = [−1, 1]` | §0.11: `h_min(±1)=−1`, `D_P=D₊+D₋`, sections `u∈{−1,0,1}`, chart `x₀/x₋₁↦t`, `x₁/x₋₁↦t²`: conic; §6.1 Check: conic `ℙ¹→ℙ²` | holds |
| same, `k = 2` | `P₂`, vertices `(±1, ±2)`, `(±2, ±1)` | §0.11: `−h_min(1,0) = 2`, `−h_min(1,1) = 3`; §6.1: `h(1,0) = 2`, `h(1,1) = 3`; `25 − 4 = 21` lattice points, `N₂ = 20` | holds |
| Sign convention: §§0.8, 0.11 minimum against §6.1 maximum | ray with `j` nonzero entries | `−min = max = k+⋯+(k−j+1) = j(2k−j+1)/2`; at `k=2`: `j=1 ↦ 2`, `j=2 ↦ 3` | agree; the identification goes through §0.8 (C01) |
| §0.11 hypothesis "`Σ_P` regular" at `Σ_k`; negative controls | standard chamber; `[−1, 1]²`; §0.11's tetrahedron, `r = 2` | chamber rays `e₁, e₁+e₂`: det `1`; `[−1,1]²` gives the 4-ray fan of `ℙ¹×ℙ¹`, not `Σ₂` (8 rays); tetrahedron: det `2`, not regular | holds; controls excluded |
| Contract bullet for §0.11 (line 2938) against the supplier's text | clauses (a)–(c) of §0.11 | supplier: generation, chart locus, closed immersion into `Proj A[x_u]`, base change; contract: generation, closed immersion into `ℙ^{|P∩M|−1}_A`, base change, projectivity | agrees; the contract omits the chart locus only |
| Scope bullet (line 2653) | ShimuraCompactifications §§0.16–0.18; AnalyticToricGeometryPartII §§0.3, 0.5, 0.11 | at this head: toric schemes over rings, support criterion, integral boundary; section modules, line bundles, lattice-point embedding | holds |
| §6.2 (sample; needs a projective compactification, MixedHodgeModulesAndIrregularHodgeTheory §10.1) | `k = 2`, balanced point `(1, −1)` | `ℙ¹ × X_k` projective by §0.11 over the field; Hessian `2/y³ = 2, −2`; FSY pp. 35–37: `ord_{E₁} = 1`, `ord_{E₂} = 0` | holds |
| §7.1 (sample; its strata are projective through §6.1) | `k = 2` over `𝔽₂` at `(1, 0)`; any `r ≥ 2` | `g₁=1+1=0`, `∂g₁/∂z₁=1=−1/z₁`; on `z_r=0`: `g₁=1+z₁A`, `∂g₁/∂z₁=A=−1/z₁` | holds |
| §11.3 proof sketch: `K̄_ℚ` projective (§6.1) | §0.11 (c) with `A = ℚ` | base change of `φ_{P_k, ℤ}` embeds `X_{k,ℚ}` in `ℙ^{N_k}_ℚ`; `K̄_ℚ` is closed in it | holds |
| Contract of gap:irregular-stationary-phase (C03) | `M = π_+E^x ⊕ E^t`, `π(x) = x²` | slope `1/2` at `∞`; critical value `−1/(4τ)`: singular at `τ = 0`; `c₁ = 1`; the contract says smooth at `0` | false; §5.2's input (slopes 1 and 0) is unaffected |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.1 | ShimuraCompactifications §0.16 | yes, unchanged by the pull request | yes: `X_{Σ,R}` for a finite fan over every commutative ring, with base change | |
| §6.1 | ShimuraCompactifications §0.17 | yes | yes: properness by the support criterion; `Σ_k` is complete | |
| §6.1 | ShimuraCompactifications §0.18 | yes | yes: boundary of a regular chart is `(x₁⋯x_r)`, flat, with reduced geometric fibres | |
| §6.1 | AnalyticToricGeometryPartII §0.3 | yes | yes: `S_A(D)` free on `χ^u`, `u ∈ W_Σ(D)`, equal to global sections | |
| §6.1 | AnalyticToricGeometryPartII §0.5 | yes | yes: `O(D)` for an integer divisor on a regular fan, over every `A` | |
| §6.1 | AnalyticToricGeometryPartII §0.11 | yes, added by this pull request | yes: generation, closed immersion into `ℙ^{|P∩M|−1}_A`, base change; `P_k` is a full-dimensional lattice polytope with regular normal fan | normal fan in §0.8's sense (C01) |
| Scope bullet (line 2653) | AnalyticToricGeometryPartII §§0.3, 0.5, 0.11 | yes | yes | |
| Contract list (line 2938) | AnalyticToricGeometryPartII §0.11 | yes | yes; the description matches §0.11 clause by clause | |

- The previous review of this folder (of another pull request's head) had no finding, no small correction and no format note, so nothing carries over.
- Merge base against head: 12 layers at both. No heading, layer, item or Lean declaration is removed, added or renamed. `main`'s README equals the merge base's. The four hunks change only the citations of one supplier (the §6.1 bullet and *Needs* line, the scope bullet, the contract bullet).
- Source locators checked against the text, 6: FSY §4.3.2 with (4.22)–(4.23) (FSY lines 1496–1534, pp. 35–36); §4.3.3 (line 1556, pp. 36–37); §5.1.2 (lines 1732–1770, pp. 40–41); Remark 3.10 (line 948, p. 22); proof of Theorem 5.8, (5.9)–(5.10) (lines 1837–1869, pp. 42–43). Page markers agree with the printed running heads.
- Seeded sample: §§6.2 and 7.1 rest on the projectivity whose supply changed, and were checked. The other targets of the sample lie in text the change neither alters nor affects.
- Library declarations opened at the pin, those §0.11 relies on: `TauCeti.AlgebraicGeometry.InvertibleSheaf.isClosedImmersion_projectiveMap` and `isImmersion_projectiveMap_of_surjective` (`TauCeti/AlgebraicGeometry/LineBundle/ProjectiveMap/Immersion.lean`); `existsUnique_projectiveMap` (`.../ProjectiveMap/UniversalProperty.lean`); `TauCeti.Toric.IsSmoothVertex` (`TauCeti/Geometry/Toric/Delzant/Basic.lean`); `edgeBasis` and `edgeEnd`, used in `TauCeti/Geometry/Toric/Delzant/Face.lean` and `.../FacetRing/PointClass.lean`.
- Elaboration of `Suggested.lean` with `lake env lean`: five "declaration uses `sorry`" warnings and nothing else. `Suggested.lean` is unchanged since the merge base, so the one-tactic probe and the binder comparison were not repeated. The automatic checks all passed; the only note is the bare `import Mathlib`.
- Dependency check: `depcheck: 30 roadmaps, 163 edges, 0 problem(s)`, with no UPWARD or CYCLE line. AnalyticToricGeometryPartII and ShimuraCompactifications are on `main` and earlier in the merge order. There are no changes outside the pull request's own folders. The other open pull request that changes this README alters one line of Layer 11, away from these hunks.
- The pull request's text: its table of new units names §0.11 for this roadmap, and its table of gaps not closed lists gap:irregular-stationary-phase. Both agree with this head, and nothing in the title or description is contradicted for this folder.

Overlap check: read KloostermanSheavesAndBesselIsocrystals, MixedHodgeModulesAndIrregularHodgeTheory, PadicDifferentialEquationsAndRigidCohomology; nothing shared by the change. The lattice-point projective embedding of a smooth toric scheme is owned by AnalyticToricGeometryPartII §0.11, and no roadmap on `main` states it.

Source independence: changed passages only; 4 passages compared with 1 source (the §6.1 bullet and *Needs* line, the scope bullet and the contract bullet, against FSY §4.3.2 and §5.1.2), none shared, since FSY does not discuss the polytope `P_k` or the projective embedding. Largest share FSY, 93 of 106 counted locators. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: the roadmap proves the theorems of Fresán–Sabbah–Yu (2018) on the motives, Hodge numbers and `L`-functions of symmetric power moments of Kloosterman sums, with functional equations through potential automorphy; Yun (2013) is a further source. The changed citation supplies the projectivity of their toric compactification (FSY §4.3.2). This rests on the README summary and FSY.

## Not verifiable

- none

## Source issues

- **Misprint** in FSY at §5.1.2, p. 41: the source says `∂g₁/∂z₁` does not vanish on the divisor `z_r = 0` for `r > 2`; it should say on its intersection with the closure of `K`, for every `r ≥ 2` (at `r = 2` the derivative is `1`); affects nothing.

## For the human reviewers

- none
