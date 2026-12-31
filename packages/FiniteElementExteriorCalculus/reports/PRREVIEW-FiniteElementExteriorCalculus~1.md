# Review of FiniteElementExteriorCalculus (pull request #10629 at 7b41264)
**Verdict:** needs changes

**Summary.** Changes are needed because the proof routes consume results unavailable at the pinned libraries or in the cited supplier sections, and the mixed convergence headline is missing from `Suggested.lean` although it is statable there. The sampled identities, moment dimensions, signs and error estimates survived the computations below. There is one small correction and two format notes. Some secondary source citations could not be verified; no separate scope or licence decision is requested.

## R01 (P2) — The proof routes require results that neither the pins nor the cited suppliers provide.

An implementer cannot discharge these prerequisites from the specified inputs. In `TauCetiRoadmap/FiniteElementExteriorCalculus/README.md`, §3.1, lines 228–237, the Lipschitz-domain implication is taken from `SimplicialMesh.hasConnectedStars_of_isLipschitzDomain`. At Tau Ceti `f98bd9c3`, `TauCeti/NumericalAnalysis/FiniteElement/Mesh.lean`, line 230, defines connected stars and line 255 proves only the one-cell case; the named implication and its linked module are absent. `TauCetiRoadmap/GalerkinMethodsAndLagrangeFiniteElements/README.md`, §2.2, lines 289–300, assumes connected stars when comparing neighbouring cells; it does not derive them from the domain. Similarly, §3.3, lines 282–285, applies `Orientation.hasWeakExtDerivOn_covectorHodgeStar_iff_hasWeakDivergenceOn`, absent at the pin. `TauCetiRoadmap/SobolevDifferentialForms/README.md`, §3.6, lines 291–294, supplies the implication for a field with a full weak derivative, not the equivalence for every field with weak divergence. On a square crossing the vertical axis, `g=(0,sign(x))` has divergence zero and `d(⋆g♭)=d(−sign(x) dx)=0`, but its full distributional derivative contains `2δ₀`; the stronger hypothesis excludes an intended input.

The same version mismatch affects the inputs explicitly labelled “on main” in the supplier contract, lines 891–910: the mixed Hodge module, bundled Sobolev-form interfaces and interval Raviart–Thomas projection are not in this pin. Cite the existing roadmap sections for the results they actually supply. Add the missing connected-stars implication at the end of GalerkinMethodsAndLagrangeFiniteElements' mesh layer and the general weak-divergence equivalence at the end of SobolevDifferentialForms' Layer 3, then cite those additions. Resolve the remaining main-only inputs against the pin or their named owners as well; a link to a later library branch is not a supplied prerequisite.

## R02 (P2) — The mixed convergence headline is statable but absent from `Suggested.lean`.

The acceptance file does not test the final assertion in the Summary, lines 15–17, and §7.3, lines 749–750: graph-norm convergence of both unknowns and L² convergence of the harmonic multiplier as the maximum cell diameter tends to zero. Its last theorem, `inclusion_iso` at line 341, tests cohomology instead. The module docstring names no missing carrier for convergence.

A probe elaborated at the pins using `Ambient`, `Graphs`, `Spaces`, `realizesGraph`, `realizesSpace` and `SimplicialMesh.meshSize`. Two simple predicates suffice: harmonics are `cycles Ω G S k ⊓ (boundaries Ω G S k)ᗮ`; a solution records the derivative pairs, membership and the three equations of §5.1. With the same domain, order, shape and adjacent-length binders as `exists_uniform_projections`, a fixed load, and `hsize : Tendsto (fun j => (T j).meshSize) atTop (𝓝 0)`, the positive-degree probe has the following conclusion (here `ds`, `du`, `dsh`, `duh` are the respective graph derivatives):

```lean
    (hc : SolvesAt G (fun _ => ⊤) k f s ds u p du)
    (hh : ∀ j, SolvesAt G (S j) k f
      (sh j) (dsh j) (uh j) (ph j) (duh j)) :
    Tendsto (fun j => ‖s-sh j‖ + ‖ds-dsh j‖ +
      ‖u-uh j‖ + ‖du-duh j‖ + ‖p-ph j‖)
      atTop (𝓝 0) := by sorry
```

Add the convergence theorem, including the degree-zero endpoint, on these carriers or their native equivalents. No ad hoc replacement for the weak complex is needed beyond the definitions already kept in the file.

## C01 — Three Lean examples only unfold the predecessor table.

The examples in `TauCetiRoadmap/FiniteElementExteriorCalculus/Suggested.lean`, lines 96–98, are all proved by `rfl`: their outputs are respectively `.trimmed 0`, `.full 3` and `.full 1`. They test no theorem about the polynomial spaces or their exactness. Move these small computations to the Checks of README §1.3; keep the conventions they illustrate.

## N01 — The README uses TeX where the project requires Unicode mathematics.

Throughout `TauCetiRoadmap/FiniteElementExteriorCalculus/README.md`, beginning at line 30, replace dollar delimiters and TeX commands with Unicode mathematics or code spans, preserving the statements.

## N02 — Several Lean declarations lack mathematical docstrings.

In `TauCetiRoadmap/FiniteElementExteriorCalculus/Suggested.lean`, add brief docstrings to the undocumented declarations, including `formsWithCoeffs`, `map_eq_range_inf`, `Family`, `Ambient`, `Graphs`, `Spaces`, `realizesGraph` and `localSpace`.

## Verified sound

The table records finite witnesses, boundary cases and negative controls; these computations are not proofs of the general targets. R01 concerns availability of prerequisites, not a counterexample to their intended mathematical statements.

| Statement | Instances tried | Left side / construction | Right side / comparison | Result | Change |
| --- | --- | --- | --- | --- | --- |
| 1.1 coefficient dimension | n=2,r=1,k=1; n=0,k=0 | Two coefficients, three monomials: 6; scalar dimension 1 | binom(2,1)binom(3,2)=6; 1 | agrees | none |
| 1.1 differentiation and restriction | u=x dy−y dx; empty open set | du=2 dx∧dy; restriction of 1 is 0 | Coordinate derivative 2; restriction not injective | agrees | none |
| 1.2 Koszul identity | u=x dy | dκu=y dx+x dy; κdu=x dy−y dx | Sum=2x dy=(s+k)u | agrees | none |
| 1.2 exceptional homotopy degree | u=1, s=k=0 | dκu=κdu=0 | (s+k)u=0; division excluded | agrees | none |
| 1.2 trimmed space | Triangle, r=k=1 | span(dx,dy,x dy−y dx), dimension 3 | binom(1,1)binom(3,1)=3 | agrees | none |
| 1.3 exact sequences | P₁⁰→P₁¹→P₀²; tetrahedron Whitney sequence | x dx closed, no affine primitive; dimensions 4,6,4,1 | Wrong pair fails; valid ranks 3,3,1 | agrees | none |
| 1.3 affine trace | z=0; reflection x↦−x | tr(dz)=0; pullback(dx)=−dx | Face dimension kills normal covector; derivative sign −1 | agrees | none |
| 2.1 integration sign | Standard triangle, reversed order | ∫dx∧dy=1/2; reversed=−1/2 | Orientation determinant ±1 times area 1/2 | agrees | none |
| 2.1 moment counts | Triangle P₁¹,T₁¹,T₂¹ | 3×2=6; 3×1=3; 6+2=8 | Polynomial dimensions 6,3,8 | agrees | none |
| 2.2 unisolvence | Quadratic and cubic scalar bubbles | Quadratic dimension 0; cubic span λ₀λ₁λ₂ | Cubic integral 1!1!1!/5!=1/120 | agrees | none |
| 2.2 face extension | One vertex moment 1, all others 0, P₁⁰ | Barycentric coordinate λᵢ | Trace 0 on opposite face; value 1 at vertex i | agrees | none |
| 2.3 commutation | [0,1], u=x² | Iu=x, dIu=1 | Idu=∫₀¹2x dx=1 | agrees | none |
| 2.3 L² obstruction | Endpoint bumps supported in [0,1/j] | Input norm→0; interpolant 1−x | Output norm=1/√3 | excludes bounded extension | none |
| 3.1 assembly | Two triangles sharing an edge | Four vertex blocks, five edge blocks | 3+3−2=4; 3+3−1=5 | agrees | none |
| 3.1 connected-star prerequisite | Two triangles meeting only at one vertex | Two incident cells, no facet chain | Connected stars false; union interior not Lipschitz at contact | hypothesis matters; implication unavailable | R01 |
| 3.2 gluing | sign(x)dx versus sign(x)dy | Tangential jump 0 versus 2dy | Weak d=0 versus 2δ₀ dx∧dy | agrees | none |
| 3.3 weak divergence | g=(0,sign(x)) on a square | div g=0; ⋆g♭=−sign(x)dx | d⋆g♭=0; full derivative has 2δ₀ | general equivalence needed | R01 |
| 3.3 Piola conventions | B=diag(−1,1,1), v=e₁ | One-form pullback −e₁; two-form proxy +e₁ | Bᵀe₁=−e₁; det(B)B⁻¹e₁=e₁ | agrees | none |
| 3.4 Whitney normalization | Standard edge 12 and triangle 012 | w₁₂=x dy−y dx; w₀₁₂=2dx∧dy | Edge integral 1; triangle integral 2×1/2=1 | agrees | none |
| 3.4 Whitney differential | Triangle, edge 12 | dw₁₂=2dx∧dy | w₀₁₂; incidence coefficient +1 | agrees | none |
| 4.1 graph norm | d=2 id on ℝ | ‖x‖V=√5|x| | Ambient Poincaré 1/2; graph Poincaré √5/2 | agrees | none |
| 4.2 commuting square | d(x,y)=x, orthogonal projection onto span(1,1) | dP(1,0)=1/2 | Qd(1,0)=1 | rejects orthogonal projection | none |
| 4.2 cohomology criterion | Zero differential on ℝ²; project onto x-axis | Cohomology dimensions 2 and 1 | For e₂, ‖e₂−Pe₂‖=‖e₂‖=1 | strict inequality excludes lost class | none |
| 4.3 harmonic gap | Tilt a=1 | μ=1; symmetric gap=1/√2 | 1/√2≤1 | agrees | none |
| 4.3 reverse gap bound | qh=(1,1)/√2 | ‖qh−PH qh‖=1/√2 | ‖(1−π)PH qh‖=1/√2 | equality | none |
| 5.1 continuous equations | Interval k=0, load 1 | u=0,p=1; test v=1 gives 1 | ∫₀¹f=1; removing constraint permits constants | agrees | none |
| 5.2 harmonic mass matrix | Incoming (1,1), M=diag(1,2) | (1,1)M(2,−1)=0 | (1,1)M(1,−1)=−1 | distinguishes mass orthogonality | none |
| 5.3 harmonic residual | Tilt a=1, f=(1,0), qh=(1,1) | σ=1,u=(1,0),p=0; σh=uh=0,ph=(1/2,1/2) | Residual=−1=−(u,qh) | correction cannot be discarded | none |
| 6.1 scaling | Dilation factor 2, n=3,k=1 | Covector pullback factor 2; volume factor 8 | L² ratio=2/√8=2^(1−3/2) | agrees | none |
| 6.1 one-dimensional grading | Adjacent lengths 1 and 1/16 | Each shape ratio=1 | Neighbour ratio=16 | shape alone insufficient | none |
| 6.2 inward deformation | [0,1], b=1−2x,a=1/2,t=1/4 | Endpoint extrema 1/8 and 7/8 | [t/2,1−t/2]=[1/8,7/8] | agrees | none |
| 6.3 pullback smoothing | Symmetric kernel, constant scale, εh=1/8 | R⁰x=3x/4+1/8; dR⁰x=3/4 | R¹dx=3/4; coefficient-only average=1 | matrix factor necessary | none |
| 6.4 inverse correction | Q=3P/4 | Restricted inverse 4/3; corrected map=P | Error norm 1/4≤1/2 | agrees | none |
| 6.4 graded-interval obstruction | δ=1/16,w=1/4 | ‖v_w−v_δ‖=√3/16; ‖v_w′‖=2 | (w−δ)/√(12w)=√3/16; √δ‖v_w′‖=1/2 | agrees | none |
| 7.1 Dupont sign | [0,1], u=x² | Hdu=x²−x; dHdu=(2x−1)dx | u−WRu=x²−x; du−WRdu=(2x−1)dx | agrees | none |
| 7.1 zero-dimensional endpoint | One vertex | H=0, WR=id | dH+Hd=0=id−WR | agrees | none |
| 7.2 two approximation orders | Nodal interpolant of x² in P₁⁰→T₁¹, uniform intervals | Scalar error h²/√30; derivative error h/√3 | Orders h² and h | agrees | none |
| 7.2 top-degree approximation | x projected to cell means | L² error h/√12 | Degree-zero top space has order h | agrees | none |
| 7.3 zero-degree endpoint | f=1 on connected domain, every mesh | u=uh=0,p=ph=1 | Total error 0, limit 0 | true endpoint absent from Lean convergence | R02 |
| Worked interval | f=x−1/2 | u=x²/4−x³/6−1/24; mean 0; endpoint derivatives 0 | −u″=x−1/2; discrete test x gives 1/12 on both sides | agrees | none |
| Worked tetrahedron | Whitney dimensions 4,6,4,1 | Differential ranks 3,3,1; adjacent products 0 | Harmonic dimensions 1,0,0,0 | agrees | none |
| Worked square ring | 8 vertices,16 edges,8 triangles | Incidence ranks 7,8 | 8−7=1;16−7−8=1;8−8=0 | agrees | none |
| Lean predecessor and test orders | Three examples; triangle r=k=1 | Predecessors T₁,P₃,P₁; cell tests have indices 0,−1 | T₀=0; negative full test space=0 | no natural-subtraction leak | C01 |
| Lean weakPair and graph | n=1,k=0,u=x,v=dx; positive compact test φ | ∫φ=−∫xφ′ | With v=0, left=0 but right=∫φ>0 | rejects zero weak derivative | none |
| Lean exists_whitney/reduce_whitney | Triangle top form; opposite edge | Formula gives 2dx∧dy; opposite trace 0 | Own-face integral 1; other-face integral 0 | agrees | none |
| Lean mixed_quasiOptimal | a=b=0; X=Y=ℝ; identity projections; c=M=1 | Identical solution triples, error 0; constant 296 | Best errors 0; bound 0≤296×0 | nonvacuous degenerate instance | none |
| Lean exists_realizations | Interval P₁⁰→P₀¹ | Graph contains (x,1); space dimensions 2,1 | Polynomial derivatives and weak derivatives both 1 | agrees | none |
| Lean exists_uniform_projections | Nonzero discrete v | Pv=v, error 0 | ‖P‖≥1, consistent with uniform C | projection law excludes zero map | none |
| Lean inclusion_iso | Interval, degree 0 | B=Bh=0; Z=Zh=constants | B∩Zh=0; B+Zh=Z | agrees | none |
| Lean inclusion_iso | Interval, degree 1 | B=Z=L²; Bh=Zh=P₀ | B∩Zh=P₀; B+Zh=L² | both directions agree | none |

- Source sample: all 15 seeded targets checked against readable texts; AFW10 §§3.1.3, 3.3–3.4, 4.1–4.2, 5.1–5.6; AFW06 §§3–5 and Theorems 7.4, 7.10/Corollary 7.5; auxiliary locators below.
- Auxiliary sources opened: AFW09 §§4–5; EG Lemmas 2.1, 3.1–3.2, Theorem 3.3, §§5.2, 6; Licht Lemma 7.7/Remark 7.12; Lunardon Lemma 3.7/Theorems 3.8, 4.3, 5.1; Arnold–Guzmán Assumption 2.4; Ern–Guermond I Theorem 23.12 in the HAL edition.
- Native declarations opened at the pins include Mathlib `extDeriv_extDeriv`/`extDeriv_pullback`, `Mathlib/Analysis/Calculus/DifferentialForm/Basic.lean:235,260`; Tau Ceti `Covector.ofCovectorL`/`coefficientCLM`, `TauCeti/Analysis/InnerProductSpace/Covector.lean:193,208`.
- Further native declarations opened: `HasWeakExtDerivOn`, `TauCeti/Analysis/Sobolev/DifferentialForm/WeakExtDeriv.lean:51`; `LpForm`, sibling `Lp.lean:34`; `inner_toGraphSpace`, `TauCeti/Analysis/InnerProductSpace/LinearPMap/GraphSpace.lean:47`; `harmonicSpaceEquivCohomology`, its `HilbertComplex/Cohomology.lean:131`; closed-range criterion, `ClosedRange.lean:136`; Laplacian graph, `HilbertComplex/Laplacian.lean:167`; both cochain lifting estimates, `TauCeti/NumericalAnalysis/Galerkin/CochainProjection.lean:72,94`.
- Suppliers: all 41 section references in the Needs clauses resolved below; the six suppliers are on main. Closest open heads #6810 and #10636 were also read; no dropped cited ids, second copy or competing FEEC folder was found.
- Lean: targeted build and direct elaboration succeeded, the latter with only six `sorry` warnings; all 43 declared names were inspected with `#check @name`; all three completeness instances remain in `mixed_quasiOptimal`, and the uniform constant precedes the mesh family. Six admitted theorems resisted the simplification probe; three existing examples close by `rfl`. The convergence probe elaborated.
- Automatic checks: dependency and section checks passed with the outputs below; no supplier-gap failure was reported. Form failures become N01; the choice warning is set aside below. The outside-folder diff is empty after the authorized exclusions; `core = true` is present; this folder changes no existing fingerprint.
- Filed text: none found.

Dependency-check output: `depcheck: 157 roadmaps, 1096 edges, 0 problem(s)`.

Section-check output: `sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SobolevDifferentialForms §1.1 | yes | yes | Gram covectors and coordinate norm |
| 1.1 | SobolevPolynomialApproximation §1.2 | yes | yes | Evaluated total-degree polynomials |
| 1.2 | SobolevPolynomialApproximation §1.6 | yes | yes | Scalar polynomial primitive |
| 2.1 | GalerkinMethodsAndLagrangeFiniteElements §2.1 | yes | yes | Reference simplex and affine geometry |
| 3.1 | GalerkinMethodsAndLagrangeFiniteElements §2.2 | yes | partly | Mesh and incidence; not the Lipschitz implication, R01 |
| 3.2 | SobolevDifferentialForms §2.1 | yes | yes | Weak exterior derivative |
| 3.2 | SobolevDifferentialForms §3.1 | yes | yes | Graph Sobolev forms |
| 3.2 | SobolevDifferentialForms §3.4 | yes | yes | Graph norms and realizations |
| 3.2 | SobolevDifferentialForms §5.1 | yes | yes | Tangential trace |
| 3.2 | SobolevDifferentialForms §5.4 | yes | yes | Piecewise representatives and gluing |
| 3.2 | MixedAndNonconformingFiniteElements §4.2 | yes | yes | Simplex facet and normal conventions |
| 3.3 | GalerkinMethodsAndLagrangeFiniteElements §4.1 | yes | yes | Lagrange functions |
| 3.3 | GalerkinMethodsAndLagrangeFiniteElements §4.2 | yes | yes | Sobolev realization |
| 3.3 | MixedAndNonconformingFiniteElements §4.1 | yes | yes | Raviart–Thomas polynomials |
| 3.3 | MixedAndNonconformingFiniteElements §4.2 | yes | yes | Flux moments |
| 3.3 | MixedAndNonconformingFiniteElements §4.3 | yes | yes | Nédélec spaces and polynomial complex |
| 3.3 | MixedAndNonconformingFiniteElements §6.1 | yes | yes | Normal assembly and divergence graph |
| 3.3 | SobolevDifferentialForms §1.2 | yes | yes | Hodge star |
| 3.3 | SobolevDifferentialForms §3.5 | yes | yes | Degree-zero and top-degree endpoints |
| 3.3 | SobolevDifferentialForms §3.6 | yes | partly | Full-gradient implication; not general equivalence, R01 |
| 3.3 | IncompressibleFluids §1.1 | yes | yes | Weak divergence against scalar tests |
| 4.1 | SobolevDifferentialForms §6.1 | yes | yes | Closed Hilbert complexes and Hodge theory |
| 4.3 | EigenvalueApproximationAndAdaptiveFiniteElements §1.2 | yes | yes | Gap and orthogonal-projection formula |
| 5.1 | GalerkinMethodsAndLagrangeFiniteElements §1.1 | yes | yes | Banach–Nečas–Babuška |
| 5.2 | MixedAndNonconformingFiniteElements §8.1 | yes | yes | Discrete Poincaré and mixed stability transfer |
| 6.1 | GalerkinMethodsAndLagrangeFiniteElements §2.1 | yes | yes | Affine scaling |
| 6.1 | GalerkinMethodsAndLagrangeFiniteElements §2.2 | yes | yes | Overlap and neighbour comparison, conditional on connected stars |
| 6.1 | GalerkinMethodsAndLagrangeFiniteElements §4.1 | yes | yes | Scalar nodal construction |
| 6.1 | GalerkinMethodsAndLagrangeFiniteElements §5.3 | yes | yes | Polynomial inverse estimates |
| 6.3 | SobolevDifferentialForms §2.1 | yes | yes | Weak testing identity |
| 6.3 | SobolevDifferentialForms §4.1 | yes | yes | Smooth pullback of weak forms |
| 7.1 | SobolevDifferentialForms §6.2 | yes | yes | Maximal weak complex |
| 7.1 | SobolevDifferentialForms §7.4 | yes | yes | Closed ranges and finite harmonics |
| 7.2 | GalerkinMethodsAndLagrangeFiniteElements §4.2 | yes | yes | Conforming scalar realization |
| 7.2 | GalerkinMethodsAndLagrangeFiniteElements §5.1 | yes | yes | Interval nodal estimates, m≥1,p=2 |
| 7.2 | GalerkinMethodsAndLagrangeFiniteElements §5.2 | yes | yes | Scott–Zhang, index m−1 |
| 7.2 | SobolevPolynomialApproximation §1.3 | yes | yes | Sobolev seminorms |
| 7.2 | SobolevPolynomialApproximation §4.1 | yes | yes | Polynomial approximation |
| 7.2 | SobolevPolynomialApproximation §5.1 | yes | yes | Point evaluation when 1<2m |
| 7.3 | SobolevDifferentialForms §6.2 | yes | yes | Same maximal complex |
| 7.3 | SobolevDifferentialForms §7.4 | yes | yes | Closed ranges and finite harmonics |

Headline inventory: stable mixed Hodge approximation (§§5.1–5.2); quasi-optimality with harmonic correction (§5.3); simultaneous uniformly L²-bounded cochain projections (§6.4); meshwise cohomology isomorphism (§7.1); convergence for every L² load (§7.3). The polynomial/Whitney constructions support these. The Lean file states the error estimate, projection existence and cohomology criterion, plus Whitney normalization; it lacks the convergence assertion in R02.

Downstream use: simultaneous bounded projections, 7 clauses: fixed bounded Lipschitz polyhedron → Conventions/SobolevDifferentialForms §6.2; conforming mesh → GalerkinMethodsAndLagrangeFiniteElements §2.2; connected stars → R01; compatible orders → §1.3; realization → §3.2; grading and uniform constants → §§6.1–6.4; one family commuting in all degrees → `hasUniformCochainProjections`/`exists_uniform_projections`.

Downstream use: cohomology isomorphism on every mesh, 6 clauses: maximal weak differential → SobolevDifferentialForms §§2.1,6.2; assembled subcomplex → §3.2; retraction → §6.4; smooth representative comparison → §§3.4,6.3,7.1; closed boundaries → SobolevDifferentialForms §7.4; injectivity and surjectivity → `inclusionIsoCriterion`/`inclusion_iso`.

Downstream use: convergence of mixed source solutions, 7 clauses: fixed L² load → `Ambient`; weak derivative pairs → `realizesGraph`; continuous and discrete equations → §§5.1–5.2; harmonic correction → §5.3; maximum diameter tending to zero → §7.2/`SimplicialMesh.meshSize`; graph approximation → §7.2; convergence conclusion → §7.3, missing Lean assertion R02. The scratch statement used genuine graph pairs and variational equations, not a hypothesis containing convergence.

Overlap check: read MixedAndNonconformingFiniteElements, GalerkinMethodsAndLagrangeFiniteElements, EigenvalueApproximationAndAdaptiveFiniteElements and SobolevDifferentialForms on main and in #6810, and UnitaryLieSuperalgebras in #10636. The first owns vector elements, the standalone divergence projection and discrete Poincaré; the second owns meshes and scalar interpolation; the third owns spectral approximation and gap; the fourth owns weak forms and continuous Hodge theory. FEEC owns the arbitrary-dimensional polynomial-form comparison and simultaneous complex. UnitaryLieSuperalgebras shares no object. The native weak-derivative predicate exists; `weakPair` is an explicit integration-by-parts presentation whose identification is requested in §3.2, not an independent proposed theory of weak differentiation.

The PR description correctly identifies a new seven-layer roadmap, the SobolevDifferentialForms consumer-only amendment and the absence of open-roadmap dependencies. It expressly distinguishes its tested library revisions from the repository pins. Its description of prior interval/box formalization agrees with [archiebrowne/FEEC's README](https://github.com/archiebrowne/FEEC/blob/main/README.md); no assertion here depends on treating that repository as a supplier.

Source independence: 20 passages compared with 6 mathematical sources, including the 15 sampled targets and five further definition/proof passages; no distinctive prose copying or reused figure/table found. AFW10 has the largest share: 21 of 48 source-name citation occurrences before References, excluding the two convention mentions. Contents compared with AFW10: independent. Its §5 is split across Layers 1–3 and 6–7, while its §3 supplies Layers 4–5; Needs force 1→2→3→6→7 and 4→5→7. The two-row moment table states the two formulas needed, rather than reproducing a source's larger element catalogue.

Research link: Arnold–Falk–Winther (2006, 2010), §§7–8 and §§3,5 respectively, use these complexes and projections for stable Hodge-Laplacian approximation and spectral applications. Arnold–Guzmán (2021), introduction and Assumption 2.4, develops local commuting projections for this programme. This link is supported by the sources, not just the README's motivation.

Scope evidence: the targets are theorems of numerical analysis, rather than computational implementations. AFW06 is verified in Acta Numerica 15 (2006) from its title page and [Cambridge's publication record](https://www.cambridge.org/core/journals/acta-numerica/article/abs/finite-element-exterior-calculus-homological-techniques-and-applications/1A2AEB067BCA561D9ED6D674026539B9); AFW10 in Bulletin of the AMS 47 (2010), from its [arXiv journal record](https://arxiv.org/abs/0906.4325). Central notions also occur in AFW09, CMAME 198 (2009); EG, Computational Methods in Applied Mathematics 16 (2016), verified in its title-page publication footnote; Licht, Mathematics of Computation 88 (2019), verified from the author's publication record; and Dupont, Springer LNM 640 (1978), verified from the publisher. Arnold's SIAM monograph (2018), Ern–Guermond's Springer volume (2021), and CW, Mathematics of Computation 77 (2008), are established published sources, although the inaccessible locators below remain uncertified. Lunardon's preprint supplies a formula for Dupont's already-published contraction. The cited authors and the repository owner archiebrowne do not match rohnerfa; no headline rests on an author's private result. Native covectors, total-degree polynomials, exterior differentiation, L² spaces and simplicial meshes are already at the pins, so the lowest layer is directly adjacent to existing formalization.

Scope: mainstream mathematics — Numerical analysis; AFW06, Acta Numerica 15 (2006), and AFW10, Bulletin of the AMS 47 (2010), carry the headline theory; CW, Mathematics of Computation 77 (2008), and Arnold, SIAM (2018), supply projection/stability results. Venues verified from source title pages and publication records.

## Not verifiable

- CW §§3–5 and Corollary 5.3: the sources service received HTTP 403 from the DOI's AMS landing page; corresponding claims were compared with AFW06/AFW10 and EG instead.
- Arnold, Theorems 5.3–5.4, p. 59: the sources service received HTTP 403 from SIAM; the discrete lifting statement was checked at the pin and the mixed result against AFW10.
- Dupont's original contraction text: publisher subscription access only; the polynomial contraction was checked in Lunardon §§3–5, with the smooth extension explicitly left as a target here.
- Ern–Guermond I, published p. 296: Theorem 23.12 was read in the legal HAL edition at printed pp. 246–247; the published pagination was not independently certified.
- Claims about newer Tau Ceti main modules were not certified as pinned inputs; the pin mismatch and the unresolved mathematical prerequisites are R01.

Automatic checks set aside as false positives: the choice warning for `whitney`; `exists_whitney` specifies every evaluation by an explicit alternating formula, so `Classical.choose` selects the uniquely determined form rather than unconstrained data.

## Source issues

- **Error** in AFW10 at §5.1.1, printed p. 49: the source says homogeneous k-form dimensions equal degree-bounded k-form dimensions in one fewer variable; it should be binom(n+r−1,n−1)binom(n,k) for n>0,r≥0; affects a stated result.
- **Misprint** in AFW10 at Theorem 4.1, printed p. 44: the source says the domain of d from degree k−1 to k is HΛᵏ; it should be HΛᵏ⁻¹; affects a stated result.
- **Misprint** in AFW10 at equation (76), printed p. 61: the source says the first two spaces both have degree zero; it should be degrees zero and one; affects nothing.
- **Misprint** in AFW06 at the proof of Lemma 4.7, printed p. 50: the source says the final vanishing integral pairs ω with an (n−k−1)-form η; it should pair ω with dη; affects the proof.
- **Misprint** in AFW06 after Theorem 4.8, printed p. 50: the source says trimmed spaces vanish for s≤1; it should be s≤0; affects nothing.
- **Misprint** in AFW06 before Theorem 4.10, printed p. 51: the source says to combine Theorems 4.8 and 4.11; it should say 4.8 and 4.9; affects nothing.
- **Misprint** in AFW06 after Theorem 4.12, printed p. 52: the source says full polynomial spaces vanish for s≤1; it should be s<0; affects nothing.
- **Misprint** in AFW06 before Theorem 4.14, printed p. 52: the source says to combine Theorem 4.12 with itself; it should combine 4.12 and 4.13; affects nothing.
- **Error** in AFW06 at Theorem 5.6, printed p. 67: the source says the approximation range extends through r+1 for both degree-r families; it should stop at r for positive-degree trimmed forms; affects a stated result.
- **Misprint** in AFW06 at the bounded-overlap display, printed p. 68: the source says the sum of local Hˢ norms is uniformly bounded by the global norm; it should sum squared norms and bound by the squared global norm; affects the proof.
- **Misprint** in AFW09 at the extension-operator display after Corollary 5.2, printed p. 13: the source says the full k-form extension is tested against scalar P_(r−dim g−1); it should use trimmed (dim g−k)-forms of order r+k−dim g; affects the proof.
- **Misprint** in EG at Theorem 3.3, printed p. 6: the source says the uniform Lᵖ bound includes p∈[0,∞]; it should be p∈[1,∞]; affects a stated result.
- **Error** in EG at §5.2, printed p. 15: the source says a merely Lipschitz variable scale gives C¹ mollified fields; it should require a smoother scale for this conclusion; affects a stated result.

## For the human reviewers

- none
