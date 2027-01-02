# Review of SingularPoissonGeometry (pull request #10052 at 91ba109)
**Verdict:** needs changes

**Summary.** Changes are needed on two points. Under the weaker hypotheses of §4.1 the bracket of invariant functions can fail to be invariant, and §3.3(4) still duplicates the Whitney extension theorem in #7211. There is one small citation correction and no format note. Some printed sources and the status of Michor’s lecture notes remain for human review.

## R01 (P2) — The weaker hypotheses of §4.1 do not give a Poisson bracket on the orbit space.

The exception “§4.1 uses less” at README lines 837–838 covers both the Lie quotient at line 848 and the assertion at lines 869–870 that “The orbit space `M/G` with the bracket of invariant functions is a Poisson differential space”. Take the proper action of ℤ₂ on (ℝ², dx ∧ dy) by (x,y) ↦ (x,−y). Its Lie algebra is zero, so μ = 0 is an equivariant momentum map. Both x and y² are invariant, but {x,y²} = 2y takes values 2 and −2 on the same orbit.

Limit the exception to the differential structure and its smooth functions, including the comparison at `Suggested.lean` lines 288–297. Retain the symplectic form and its preservation by G for the Lie quotient and orbit bracket. The pin requires both in `TauCeti/Geometry/Symplectic/Hamiltonian/Reduction/SingularPoisson/SmoothFunctions.lean`, lines 503–505 and 572–576. The smooth algebra at lines 126–144 needs neither.

## R02 (P2) — The compact scalar Whitney extension theorem still has two owners.

The proof in §3.4, lines 646–650, still schedules a second extension theorem through §3.3(4), lines 557–565 and 1106–1107. In #7211, `TauCetiRoadmap/MotivicEtaleKTheory/README.md` §3.5, lines 362–364, take U = ℝⁿ, E = ℝ and A compact. Its uniform remainder estimates include K = A, and the estimate on A restricts to every compact K ⊆ A. Both conclusions prescribe all partial derivatives on A.

Main has only a request at line 728 of that README. Give the general theorem one shared home, for example by adding it to DifferentialGeometry beside the calculus of Layers 0–1 in this pull request. Cite that section for the compact application and coordinate the same citation with #7211.

## C01 — The Hilbert map properties are in Michor’s Lemma 3.2.

The pointer at README lines 518–519 leads to smooth factorization and the homogeneous reduction in [Michor §3.7, p. 16](https://www.mat.univie.ac.at/~michor/tgbook.pdf). Cite Lemma 3.2(1)–(3), pp. 11–12, for properness, separation and the embedding for arbitrary generators. The polynomial change of generators follows directly from generation in both directions.

## Previous findings

- R01 — repaired: Conventions 5, lines 103–107, fixes the form or the fields and reverses the other datum.
- R02 — repaired: Lines 108–110, 154–158, 262–271 and 292–295 impose the boundary restrictions on actions, flows and immersed manifolds.
- R03 — repaired: Lines 582–589 localize the global theorem by invariant cutoffs and glue on an ambient neighbourhood.
- R04 — not repaired: Lines 557–565 and 1106–1107 still assign compact scalar Whitney extension to §3.3(4). See R02.
- R05 — repaired: Lines 115–122, 504–505, 545–551 and 607–614 allow arbitrary generators and make the homogeneous reduction before formal substitution.
- R06 — partly repaired: Lines 863–869 and the Lean docstring allow degenerate forms for the comparison. Lines 837–838 extend that exception to the whole section. See R01.

## Verified sound

| Statement | Instances tried | Computed on construction | Computed on asserted side | Result | Change |
|---|---|---|---|---|---|
| Conventions 5 | f=y, ω=dx∧dy | ι(−∂ₓ)ω=ι(∂ₓ)(−ω)=−dy | −df=−dy, reversing both gives dy | Equal singly | — |
| Conventions 6 | Sign action on ℝ², μ=0 | Stabilizers at and away from zero have orders 2 and 1 | Vertex and punctured cone each have one component | Equal | — |
| §1.1 manifold maps | Half-line, t² and √t | Coordinate pullbacks have right slopes 0 and +∞ at 0 | First smooth, second fails C¹ | Both directions | — |
| §1.2 charts | Standard line, e=x and e=x³ | Identity gives x, every F(x³) has derivative 0 at 0 | Germ x has derivative 1 | Only identity passes | — |
| §1.4 flows | ∂ₓ through 0 on line and half-line | t ↦ t on ℝ and [0,∞) | Joint domains ℝ² and x+t≥0 for x≥0 | Only first open | — |
| §1.5 maximality | Translation orbit, (0,∞) and [0,∞) | Tangent ranks both 1 | Interiors both (0,∞), second misses 0 | Boundary excluded | — |
| §3.1 invariance and generators | Sign action, dimension 1 and 0 | (−2)²=4, −2≠2, no variables in dimension 0 | ℝ[x²] and ℝ, generator counts 1 and 0 | Equal | — |
| Conventions 7, Hilbert map | σ=1+x² | σ(0)=1, σ(2)=5 | σ−1 gives 0,4 | Generates, inhomogeneous | — |
| §3.2 orbit equality | Sign action, 2,−2,3 | Images 5,5,10 | Orbits {±2},{±2},{±3} | Both directions | C01 |
| §3.2 nonabelian separation | S₃ permutes (1,2,3) | Elementary symmetric values (6,11,6) on six permutations | Roots of T³−6T²+11T−6 are 1,2,3 | One orbit | — |
| §3.2 properness | σ=1+x² | Inverse image of [1,5] is [−2,2] | x²≤4 gives same compact interval | Equal | C01 |
| §3.2 closed embedding | Sign quotient coordinate r=abs(x) | r ↦ 1+r² has closed image [1,∞) | √(5−1)=2 recovers orbit {±2} | Inverse continuous | C01 |
| §3.2 semialgebraic image | abs(x)<2 | 1+x² ranges over [1,5) | 0≤t−1<4 | Equal | — |
| §3.3(2) formal Schwarz | (1,x²), f=exp(x²) | 1+x²+x⁴/2 through degree 4 | 1+t+t²/2 at t=x² | Constant omitted | — |
| §3.3(4) Whitney extension | A=[0,1], f=x², m=2 | Jet (x²,2x,2), remainders (0,0,0) | Same on every compact K⊆A including A | Same target | R02 |
| §3.4 global lift | σ=1+x², f=x⁴ | f(−2)=16 | F(5)=(5−1)²=16 | Equal | — |
| §3.4 open lift | U=ℝ∖{0}, f=1/x² | f(±2)=1/4, glued value (1/3+2/3)/4=1/4 | F(t)=1/(t−1) on t>1 gives 1/4 at 5 | Equal | — |
| §3.4 polar axis | d=2, Δ=[−1,1], t′=0 | y′=0, B(√s,0)=(s,0) | Axis segment 0≤s≤t≤1 | Contained | — |
| §3.4 polar cutoff | d=2, r=−√3/2, y=1, h(r,y)=exp(−1/r²) off zero | B=(3/4,3/4), β₀=(√3/2,1) | Both terms before weighting give exp(−4/3), all jets at zero vanish | Equal | — |
| §3.4 sphere lift | Sign action, S⁰, h(t,±1)=exp(−1/t²) off zero | x/abs(x)=±1, σ(±1)=1 | At t=±1 both averages give exp(−1), zero jet at t=0 | Equal | — |
| §3.5 slice chart | Sign action, radius 2, σ=1+x² | Ball image [1,5) | [1,∞) intersected with t−1<4 gives [1,5) | Equal | — |
| §4.1 smooth comparison | Trivial group on ℝ², ω=μ=0 | Z/G=ℝ², f=x has global lift x | Identity chart, local lifts x, vanishing ideal 0 | Equal | — |
| §4.1 Lie quotient | Same zero form | Flat map rank 0, kernel dimension 2 | Symplectic hypothesis requires rank 2 | Unavailable | R01 |
| §4.1 orbit bracket | Reflection y ↦ −y at (0,±1) | Invariants (x,y²)=(0,1) at both points | Bracket values 2 and −2 | Fails descent | R01 |

Rows for untouched statements stand as in the previous review of `400e1e6`.

- Checked 9 [Michor](https://www.mat.univie.ac.at/~michor/tgbook.pdf) units, Corollary 2.10, Lemma 3.2, §§3.4, 3.7, 3.11, 3.14–3.16 and 3.21, pp. 10–16, 17–18, 20–26 and 32.
- Checked 4 [Arms–Cushman–Gotay](https://www.pims.math.ca/~gotay/ACG.pdf) groups, (2), (3)–(5), Proposition 2 and the Appendix, author copy pp. 3–4, 8–9 and 19.
- Mathlib 3b556f8, 5 boundary declarations in `Geometry/Manifold/IsManifold/Basic.lean` 586, 777, 803, `IsManifold/InteriorBoundary.lean` 168 and `Instances/Real.lean` 202.
- Tau Ceti cfcbe3f, 9 flow and reduction declarations in `Geometry/Manifold/Flow/Basic.lean` 592, 601 and under `Geometry/Symplectic/Hamiltonian/` in `MomentMap.lean` 184, `EquivariantMomentMap/Basic.lean` 302 and `Reduction/SingularPoisson/SmoothFunctions.lean` 126, 140, 148, 467, 572.
- All 16 external section citations on Needs lines resolved on main. The title and description cover the new folder and seven suppliers. No other files changed, no fingerprint transitions, `core = true`.
- Targeted build and supplier-gap check passed. `depcheck: 160 roadmaps, 1124 edges, 0 problem(s)` and `sections: 0 finding(s) against bedeb343ae3f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Direct elaboration gave only 10 `sorry` warnings. All 19 declarations checked with `#check @name`. No lost binders, including both Sikorski instances on Smooth and one on IsChart. “structure of” at line 38 is prose. No admission closed by `simp`, `rfl` or `infer_instance`.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions 5 | LieGroupoidsPoisson §G4.1 | main 1010–1027 | yes | Bracket on covectors |
| Conventions 5 | LieGroupoidsPoisson §G4.6A | main 1191–1201 | yes | Positive linear bracket |
| Conventions 5 | HamiltonianReduction Conventions | main 68–88 | yes | Left action, positive contraction |
| 2.5 | LieGroupoidsPoisson §G4.1 | main 1010–1027 | yes | Jacobi and bivector |
| 2.5 | LieGroupoidsPoisson §G4.5 | main 1153–1168 | yes | Leaf form on sharp images |
| 3.4 | SmoothBundlesConnections §B1.4 | main 482–500 | yes | Compact stabilizer and slice |
| 3.4 | NoncommutativeGeometry §N1.Tensor | main 65–103 | yes | Real completed projective tensor and maps |
| 3.4 | SpectralManifolds §3.2 | main 571–580 | yes | Open mapping for F-spaces |
| 3.4 | SpectralManifolds §3.6 | main 705–721 | yes | Real nuclear spaces and closed subspaces |
| 3.4 | LocallyConvexDuality §5.2 | main 1221–1235 | yes | One nuclear factor suffices |
| 3.4 | SpectralManifolds §10.6 | main 1836–1844 | yes | Geometric triples only |
| 3.5 | SmoothBundlesConnections §B1.4 | main 482–500 | yes | Equivariant balls and tubes |
| 3.6 | Orbifolds §3.1 | main 587–610 | yes | Compact orbit types |
| 3.6 | SmoothBundlesConnections §B1.4 | main 494–500 | yes | Stabilizer slice |
| 3.7 | Orbifolds §1.4 | main 238–246 | yes | Locally free actions |
| 3.7 | Orbifolds §2.6 | main 523–539 | yes | Quotient plots |
| 4.3 | HamiltonianReduction §R3.2 | main 1631–1645 | yes | Zero orbit is closed |
| 4.3 | SmoothBundlesConnections §B1.4 | main 482–500 | yes | Averaging and tube |
| 4.5 | HamiltonianReduction §R3.1 | main 1533–1546 ff. | yes | Proper Hamiltonian slice |
| 4.5 | HamiltonianReduction §R3.2 | main 1631–1645 | yes | Frontier and charts |

Overlap check: read Orbifolds and LieGroupoidsPoisson (main and #6810), HamiltonianReduction and ConvexityToric (main), GeometricQuantization (#6810), HamiltonianSystems (#480) and IntegrableSystems (#6682). No results-list entries. Orbifolds owns finite isotropy and coarse plots, LieGroupoidsPoisson smooth leaves, HamiltonianReduction strata and ConvexityToric convexity. Quantization, smooth dynamics and integrability share no changed target. Singular comparisons belong here. MotivicEtaleKTheory #7211 overlaps on Whitney extension (R02).

Source independence: changed passages only, 12 passages compared with 2 sources (Michor and Arms–Cushman–Gotay), no copied expression or reused material found. Śniatycki has 39 of 77 explicitly author-named locator groups before References. Layer order unchanged, so the previous chapter comparison stands. Śniatycki’s text and detailed subsection order remain unverified.

Research link: [Sjamaar and Lerman (1991), abstract](https://annals.math.princeton.edu/1991/134-2/p05), build Hamiltonian dynamics on stratified spaces using the reduced Poisson algebra of Arms, Cushman and Gotay (1991). [Arms, Cushman and Gotay, §4](https://www.pims.math.ca/~gotay/ACG.pdf), apply compact invariant theory to functions on orbit spaces.

Scope: mainstream mathematics — symplectic geometry. Publisher listings confirm [Śniatycki](https://www.cambridge.org/core/books/differential-geometry-of-singular-spaces-and-reduction-of-symmetry/7D73498C35A5975594605428DA8F9267) (Cambridge 2013), [Schwarz](https://www.sciencedirect.com/author/7201633538/gerald-w-schwarz) (Topology 14, 1975), [Pflaum](https://link.springer.com/book/10.1007/3-540-45436-5) (Springer 2001), [Sjamaar–Lerman](https://annals.math.princeton.edu/1991/134-2/p05) (Annals 134, 1991). [ACG title page](https://www.pims.math.ca/~gotay/ACG.pdf) gives Springer MSRI 22, 1991. No author or repository owner matches tobiasdiez. §1.1 directly uses Mathlib topology and calculus.

## Not verifiable

- Śniatycki, Chapters 2–4 and 6, including the contraction convention. Cambridge exposed chapter records only.
- Sjamaar–Lerman, Remarks 1.3 and 2.6 and the reduction results. The Annals abstract and JSTOR record did not expose the proofs.
- Field, Theorem 6.6.1 and Remark 6.6.3, Pflaum, Theorems 4.4.2–3 and Schwarz (1975). World Scientific returned 403, and Springer and Elsevier offered no accessible text.
- Trèves, Proposition 43.9 and Theorems 51.5–6, Poénaru and Tougeron. The title and publisher records yielded no readable texts.
- Arms–Cushman–Gotay. The author copy has its own pagination, which I could not compare with the proceedings.

Automatic checks set aside as false positives: README lines 655–656 enclose both exponents in one multiline code span. The local instances at Suggested.lean lines 150, 167 and 190 select the action of ρ defined at lines 143–145. An independent action could give a different orbit relation.

## Source issues

- **Misprint** in ACG at Theorem 1 after (3), author-copy p. 4: the source says the second extension represents gμ; it should be hμ, the second input; affects nothing.
- **Error** in ACG at Proposition 2, author-copy p. 9: the source says to sum hᵢFᵢ after defining Fᵢ = hᵢfᵢ, giving 1/2 for two equal weights and constant data 1; it should be the sum of Fᵢ, giving 1; affects the proof.
- **Gap** in Michor at Lemma 3.14, p. 22: the source says the normalized coordinates at t′ lie in Δ even when t′ = 0; it should be a separate axis argument at zero because the negative powers are undefined; affects the proof.
- **Gap** in Michor at Lemma 3.14, p. 24: the source says prescribing values on the outer cone yields a smooth ambient function; it should be a smooth cutoff between the Whitney extension and the positive inverse branch where their prescribed values agree; affects the proof.

## For the human reviewers

- Can the dominant source, Śniatycki (README 1215–1216), be checked for wording and subsection order in Chapters 2–4 and 6? Only chapter-level contents were accessible.
- Can the inaccessible primary locators above be checked in print, particularly Sjamaar–Lerman for §§4.3–4.5 and Field and Pflaum for §3.4?
- Michor's author copy (README 1228–1231) is marked as a March 2005 draft. I found no explicit reuse licence or copied exposition. Does the attribution suffice for the proof outline in §3.4?
