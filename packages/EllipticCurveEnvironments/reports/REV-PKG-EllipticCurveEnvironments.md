<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46391#issuecomment-8091771513 -->
Review (codex) of 3fd6214

Verdict: accepted

**Source independence:** 19 passages compared with 2 sources, no copied exposition found; largest share OAI26lib, 14 of 15 section-level source-locator blocks (the fourteen numbered sections versus the manuscript-comparison section); source module contents and manuscript contents compared: the mathematical dependency grouping is independent.

**Research link:** The objects are the elliptic input to OpenAI's 2026 formal arithmetic joint statement: OAI26lib `arithmetic_of_window` consumes environment existence, and the README connects that input through Parts II–III to rank, zeros and Tate–Shafarevich statements. OAI26BSD §§3.2–3.3 supplies the manuscript comparison, not a replacement proof of the environment laws.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the unrefereed OpenAI mathematics collection's objects and formal results. The subject is arithmetic and complex geometry. The cited EC modules carry the central notions; the additional comparisons use native theta, elliptic-curve and field theory. The lowest layer starts with the pinned circle and period-pair APIs.

**Summary.** Accepted with one small correction about recording a supplier revision in the port's merge order, and no format notes or blocking findings. The fourteen sampled mathematical sections, the supplier addition and all fifteen filed sections were compared; the acceptance file elaborates with only its seven expected `sorry` warnings. The computations below check the pairing orientation, theta normalisation, tangent case, bad-reduction counts and the arithmetic parameters, while keeping the existence statement at its filed T3 status.

## C01 — The port must name the revision supplying DeligneWeightsAndPurity §0.20.

A reader of the eventual pull request needs to know which supplier revision must merge first. The supplier contract in `packages/EllipticCurveEnvironments/README.md`, line 543, uses DeligneWeightsAndPurity §0.20(v)–(vii). Main has §0.5 and ends the preliminary layer at §0.19; pull request 9167 supplies §0.20 in `TauCetiRoadmap/DeligneWeightsAndPurity/README.md`, lines 425–431. Its statements do cover the use: cardinality of ℂ_p, extension of two embeddings, and fixed fields in characteristic zero. Record pull request 9167 as preceding this port in its description and merge-order paragraph. The package's existing packaging report already records this requirement; preserve it in the actual port. No mathematical statement or supplier ownership needs changing.

## Verified sound

There were no previous package-review findings and no maintainer notes to adjudicate. The earlier design review's nonblocking points were checked against the package: the group law is on Mathlib's point group (3.9(e)); arbitrary field coefficients are retained separately in 3.9(f), with the filed integral form still present; the cardinality supplier follows the transferred material to DeligneWeightsAndPurity §0.20; and the numerical tangent and characteristic witnesses are present. No package source file or supplier file was changed during this review.

The package contains mathematical definitions, statements and routes, rather than a computational procedure. It does not restrict its trace definition to good reduction: 4.11(b) counts the nonsingular locus at every prime, and 4.14(e) explicitly requires good reduction when comparing that count with the library's Frobenius trace. The general ζ-slope addition is supplied as an actual unit, including tangency. Definitions have real bodies, and neither acceptance file introduces an axiom, admitted data, a `set_option`, a free condition standing for missing mathematics, or a hypothesis containing a headline conclusion. The metadata's `core = true` is appropriate for number theory.

### Sources and statuses

Both manifest entries were checked. OAI26lib was read at the recorded commit 25d68c071b4859f800ddbe07a3d51f37830104d2, through the authors' repository; the additional modules were obtained through the sources service under that existing key. OAI26BSD was read in the supplied extraction of the December 19 edition. No author-recorded manifest entry was replaced. The README flags no locator as unverified.

In the following table, EC and TR have the expansions given in the README's Conventions. A range identifies the relevant declarations in the source extraction, not a replacement locator for the roadmap. Definitions were compared field by field; theorem statements were compared with their standing binders and the proof bodies at these locators. In particular, assertions about arbitrary gauges do not acquire a continuity hypothesis from the source.

| Sampled target | Source opened and comparison | Result |
| --- | --- | --- |
| 1.1 The torus and its grids | OAI26lib EC/Torus.lean, `Z`, `Pt`, `pr`, `norm_pr`, `grid`, `Grid.ofPair`, `Grid.card`, `exists_order`; the file through its last declaration. Positive n is required for finite cardinality and cancellation; scalar division is totalised at zero. | The source supports all four clauses; native circle replacements preserve the norm and lift convention. |
| 1.2 Bicharacters | EC/Bichar.lean, `Bichar`, `Perfect`, `pi`, `sum_row`, `sum_col`, `orthogonal`. The last identity uses alternation as well as nondegeneracy; finite sums are interpreted in the coefficient field. | Hypotheses and the order of the two factors agree. |
| 1.3 Hamel projections and pairing | EC/Phase.lean, `Hamel`, `hamel_exists`, `bar_grid`, `bar_bar`, `phase`, `phase_sq_period`, `phase_tors`, `Grid.chi_eq`, `Grid.chi_pow`, `Grid.perfect`. | The chosen source projection satisfies the explicit parameter's two laws. The arguments work for every such projection; the analytic comparison has the supplier's negative determinant sign. |
| 2.4 Theta and Weierstrass functions | TR/Theta.lean, `theta`, `deriv_theta_zero`, `L`, `L_one`, `L_tau`, `L_neg`, `L_regular` (extraction lines 236–422); TR/Weierstrass.lean; TR/Fay.lean, slope, tangent and coordinate-addition declarations, including lines 267–354; TR/Upper.lean, `exists_scale_std`, `uniformizing_pair`. | The normalised derivative is one. The tangent formula uses twice the ζ defect. The source's elliptic functions are compared through the pinned native period-pair API rather than redeclared. |
| 2.5 Theta data and sections | EC/Theta.lean, `Theta`, `q`, `lin`, `frame`, `frame_period`, `sigma`, `psi`, coordinates, `changeAt`, `trace`, `Hol`, `Sec`, `Regular`; EC/Section.lean, `space`; EC/Sigma.lean, `q_quad_add`, `q_quad_period`. | Scale, arbitrary gauge, Hamel phase, label and degree are all carried. The zero values of coordinates and L are total-function conventions, not affine coordinates of the origin. |
| 2.6 Calculus | EC/Section.lean, multiplier laws and `Sec` operations through `sec_of_pull`; EC/Sigma.lean through `eventually_psi_ne`. | Negative and zero pullback integers are retained; the converse requires n ≥ 1; division requires a nowhere-zero denominator. The derivative at a lattice point is ε(l). |
| 2.7 Division and factorisation | EC/Division.lean, `divide`, `divide_psi`, `sec_local`, `sec_glue`; EC/Factor.lean, `constant`, `zero_of_negative`, `factor_one`, `phase_of_zero`, `factor_pos`, `factor`, `ext_finset`, `ext_generic`. | Simple-zero division and the integer lattice correction in degree zero agree. The added comparison with native theta sections is justified by the two computed automorphy factors below. |
| 3.8 Coordinates and chord law | EC/Coord.lean, `x_chart`, `y_chart`, `x_eq_iff`, `xy_inj`, `xy_surj`, `diff_sigma`, `zeta_coord`, `ChordData`, `chord`, `slope_formula`. | Scaling gives y = ℘′/(2s³), not ℘′/s³. All three nonzero-point conditions are retained in the chord formulas; zero and opposite-point slopes are separately totalised. |
| 3.9 Curves by coordinates | EC/Curve.lean, `Smooth`, `On.discriminant_expansion`, `Slope`, `Chord`, `Curve`, `map`, `mem_range`. | The coordinate datum is equivalent to the native point group, including the separate origin. Characteristic 3 is allowed when a ≠ 0. The field-coefficient extension is separate from the filed integral statement. |
| 3.10 Theta model | EC/Model.lean, `Fits`, `exists_fits` (lines 90–101), `auto_eq_map`, `auto_slope`, `auto_zeta`; EC/Atlas.lean, `Model`. | The source constructs a trivial gauge. The action is tied to both coordinates. Its ζ assertion is restricted to torsion, where the additive defect vanishes. |
| 4.11 Places and metrics | EC/Atlas.lean, `World`, `World.v`, `curveTrace`, `Good`, `Geo`; RankCircuits/Place.lean, `Cp`, `FinEmb` (lines 14–21); EC/Extend.lean, `mk_Cp`, `extend_pair_Cp`. | All places, metric bounds and the nonsingular-point count agree. The consistency consequences follow directly from the multiplier and parallelogram laws. |
| 4.12 Bases | EC/Atlas.lean, `Base`, `level`, `height` (the full structure, including the density and bad-place torsion bounds). | Positive rank, a torsion-free fixed subgroup, all-place conditions, and every constant are preserved. The additional rank conclusion follows from fixed fields and the density argument, not from an assumption of the conclusion. |
| 4.13 Adequacy and jobs | EC/Atlas.lean, `fullLevel`, `UnramifiedAt`, `Adequate`, `Env`, `Job` and its attached data; EC/Job.lean through `IsTotallyComplex`; EC/Extend.lean, extension and fixed-field results. | The divisibility bound is retained as divisibility, not an inequality. The exponents 4, 8, 32 and 256+ℓ agree. Extension actions obey the group laws on S_k and on full-level points; no global coherent choice of extensions is needed. |
| 4.14 Angles and existence | EC/Atlas.lean, angle, flip, matching, admissibility, `Existence`; EC/Existence.lean, `existence` (lines 107–117); RankCircuits/Analytic/HW.lean, `arithmetic_of_window` (lines 37–49). | Rank zero has an empty independent family and does not force an untwisted base. The source has a closed proof term for its chosen projection. The package preserves T3 and does not claim a proof for arbitrary β. |

The manuscript comparison was checked separately at §3.2, printed p. 24; Definitions 3.4–3.6 and Theorem 3.7, p. 25; Definition 3.8 and the metric construction, p. 31; Definitions 3.9–3.10 and Lemma 3.11, p. 32; §3.3.1.5, equation (3.5), p. 36; and Definition 3.15, p. 37. The printed running heads, not extraction page markers, establish these pages. The source really uses dyadic division and auxiliary 5- and 7-primary torsion, unlike the formal environment's single ℓ. It bounds the common field's degree and root discriminant; it does not state the environment's divisibility condition. The roadmap correctly presents these as differences rather than identifying the constructions.

### Adversarial computations

These are tests of the statements and conventions, not proofs by numerical experiment. Numerical complex values below use τ = 0.3 + 1.1i and convergent theta Fourier sums, differentiated analytically; twelve terms suffice for the displayed precision. The two chord tests were computed independently of the supplied decimal answers. Equalities with decimal values agree to better than 10⁻⁹ in these tests. Algebraic and finite-field rows are exact.

| Statement | Instances tried | Values computed on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 projection norm | z = (0.7,0.2), and z = (1/2,0) | Norms 0.3 ≤ 0.7; at the boundary 0.5 = 0.5. An integral nonzero vector (1,0) has norm 1 and projection 0. | Equality requires the stated small-norm hypothesis. | None |
| 1.1 grids and division | n = 0,1,2; z = (1,0) | G₀ = T², G₁ has 1 point, G₂ has 4; each nonzero G₂ point gives 2·(1/2) = 1. At n = 0, 0(z/0) = 0 ≠ z; composition with a zero denominator gives 0 = 0. | Positive-n restrictions are necessary and present. | None |
| 1.2 orthogonality | Trivial group; alternating pairing on (ℤ/2)² | Row sums 1 = 1 in rank zero; 4 = 4 at zero and 1−1+1−1 = 0 at a nonzero character. Convolution is 4 on the diagonal and 0 off it. | Correct. | None |
| 1.2 wrong pairings | B(x,y)=ω^(xy) on ℤ/3; trivial pairing on ℤ/2 | At x=y=1 the first convolution is 1+ω²+ω = 0, whereas the proposed diagonal value would be 3. The trivial pairing's nonzero row is 2, whereas the required value is 0. | Alternation and nondegeneracy exclude different wrong models. | None |
| 1.3 Hamel projection and phase | Rational basis vectors; omitted projection on (√2,0) | β fixes rational coordinates. φ((1,0),(0,1/2)) = i; its square is −1. Without β the corresponding irrational value is exp(πi√2), not a root of unity. | Projection and factor π are necessary. | None |
| 1.3 perfect grid pairing and analytic comparison | n = 1,3, arguments (1/n,0),(0,1/n) | n=1: 1. At n=3: −1/2−(√3/2)i = e₃(1/3,τ/3); reversed arguments give −1/2+(√3/2)i. Both cubes are 1. | The supplier and package orientations agree. | None |
| 2.4 theta normalisation | w = 0 and translation by 1 | θ′(0)=1; the unnormalised numerator has derivative πθ₁′(0). The quotient's translation multiplier is −1 on both sides. | The denominator fixes the scale and is nonzero. | None |
| 2.4 given invariants | (p,q)=(3,1), and the fitted coefficients (a,b)=(0,1) | 3³−27=0 and the cubic is (X−1)(X+1/2)². For (0,1), (g₂,g₃)=(0,−4) gives discriminant −432 = −16·27. | The singular case is correctly excluded; the signs of the fit agree. | None |
| 2.4(c) and supplier 4.5, tangent | z=w=0.13+0.21i | m=−6.0229709958+10.4967288122i = ℘″(w)/℘′(w). First identity 0=0; second sides −3.2935117435−2.7923995491i; third sides 15.3201457441+9.4269386441i; fourth sides −959.9997884221+1297.9420992892i. | All four identities hold at the formerly missing tangent case. Omitting the factor 2 halves m. | None |
| 2.4(c) and supplier 4.5, secant | z=0.23+0.17i, w=−0.31+0.42i | m=−3.9390231930+4.4499907571i on both definitions. First sides 41.3238622938+77.6041171592i; second −3.0336359165−0.3889395612i; third −8.8310912865−12.8139407178i; fourth −725.4880999002−490.4081028702i. | Four identities and signs agree. | None |
| 2.5 lattice sign and frame | l=(1,0),(0,1),(1,1),(2,0); trivial gauge | ε values −1,−1,−1,1. q((0,1),(0,1))=exp(πiτ), with modulus exp(−1.1π), not 1. For lattice l and rational y, Φ(l,y)=φ(l,y), e.g. both i at l=(1,0), y=(0,1/2). | Neither a missing mixed sign nor a unitary q satisfies the formulas. | None |
| 2.5–2.6 σ multiplier and size | x=(0.2,0.1), l=(1,0), trivial gauge, s=1 | σ(l+x)=−0.1685722447−0.1564601702i = −φ(l,x)σ(x). Its norm is 0.2299921445, also the theta norm times exp(−πv² Im τ). | Gauge and exponential normalisations agree. | None |
| 2.6 pullback, derivative and translates | n=−1,0,2; ψ_z at x=−z | Degrees d,0,4d and labels −z,0,2z. σ(2·) has four torus zeros. Dσ(0)=1, while D(2σ)(0)=2; ψ_z(−z)=0 and its specified local derivative is ε(0)φ(z,−z)=1. | Negative and zero pullbacks are consistent; scaling is detected. | None |
| 2.7 division | f=σ²,g=σ; also f=σ,g=σ² | First local quotient has value 0 and belongs to degree 1. In the second example Dg(0)=0, so the simple-zero hypothesis fails; a holomorphic reciprocal would have a pole. | The denominator condition excludes the wrong division. | None |
| 2.7 factorisation and gluing boundaries | d<0; d=0,z=0 or integral l; d=1 | Negative degree gives zero. Constant c≠0 has n=0,l=0 and product 1, yielding c=c. At integral label l the degree-zero section is cφ(l,·)²; at nonintegral label the space is zero. At degree one f=cψ_z has its zero at −z. An empty gluing family cannot cover the nonempty plane. | The lattice correction and nonzero-section condition are essential. | None |
| 2.7(d) classical theta comparison | (d,z)=(0,0),(1,0),(1,(0,1/4)) | Characteristics (0,0),(1/2,1/2),(3/4,1/2). The last 1-translation ratio is −i=e(3/4); the opposite sign would give i. At d=1,z=0 the image is sθ and both multipliers are the usual odd-theta multipliers. | Explicit map and signs agree with the pinned definition. | None |
| 3.8 origin, inverse and half-period | P=0; Q=−P; 2P=0 | Total coordinates at 0 are (0,0), which on y²=x³+1 would give 0≠1, so the equation excludes 0. m(P,−P)=0. On G₂, ζ(P)=−ζ(P), hence ζ(P)=0; P+P=0 excludes the vertical tangent. | Junk values are not used as geometric points. | None |
| 3.9 chord law and smoothness | y²=x³+1, P=(2,3); characteristics 2 and 3 | Δ=−432. Slope 2 gives 2P=(0,1); slope 1 gives 3P=(−1,0), so P has order 6. Chord symmetric identities give 4=4 and 0=0. Characteristic 2 gives Δ=0; in characteristic 3, a=b=1 gives Δ=2 and doubling (0,1) with slope 2 gives (1,0), satisfying 0=1+1+1. | All allowed characteristics work; integral coefficients are not needed for the polynomial identities. | None |
| 3.9 comparison and base change | Identity field map; ℚ→ℂ; origin versus an affine point | Identity transport returns the same point. A complex point is in the rational image precisely when both coordinates are rational; the origin maps to the origin even if an affine point has coordinate values (0,0). | The separate zero test prevents confusing the origin with an affine point. | None |
| 3.10 fitting and action | (a,b)=(0,1); identity automorphism; torsion orders 2 and 3 | g₂³−27g₃²=−432 as above. The identity fixes both coordinates and therefore every point. For torsion, the ζ defect satisfies 2δ=0 or 3δ=0, hence δ=0 in ℂ; on order 2 both ζ values are explicitly 0. | Action compatibility follows from the concrete coordinates; it is not assumed as the desired ζ law. | None |
| 4.11 traces at good and bad primes | y²=x³+1 at p=2,3,5,7 | Nonsingular projective counts 2,3,6,12 give traces 1,1,0,−4. At p=3 the full projective count is 4, giving library trace 0 instead of 1. | The two notions are deliberately distinguished. | None |
| 4.11 metric consistency | P=Q=0; P=0; Q=P; finite place p | Parallelogram gives 2N(0)=4N(0), so N(0)=0; then N(−P)=N(P) and N(2P)=4N(P). σ(0)=0=δ(0)·1 gives δ(0)=0. The absolute value of the root-of-unity multiplier is 1; that of p is 1/p. | The laws are lift-independent. | None |
| 4.12 rank bound | r=2, proposed seeds contained in a line; rank-zero candidate | A vector of length C+1 perpendicular to the line has distance at least C+1>C. A zero-rank base fails 1≤r. For independent ν(P_i), an integral relation maps to the same real relation, forcing every coefficient to be 0. | Density forces the asserted number of independent points; no finite-generation assumption is needed. | None |
| 4.13 levels and auxiliary order | n=0,1; ℓ=11,k=C=100 | Γ₀=T² and Γ₁=Γ. N/N′=d²⁸ and N/d⁸=32d²⁴ are integers. For 1≤|n|≤d³, N′|n|/d⁸≤32/d<1, precluding d⁸ dividing N′n. | No subtraction or zero-level error; signs of n do not matter. | None |
| 4.13 unramifiedness | ℚ(i), conjugation, x=i; ℚ(∛2) | Norm of −2i is 1/2 at 2 and 1 at 5. Conjugation is inertia at the prime over 2 and fails the condition at 5. Aut(ℚ(∛2)/ℚ)=1 but 3 ramifies, so the comparison would fail without Galois. | The Galois hypothesis is required and present. | None |
| 4.13 field contents and action | The two rational lifts (1,0),(0,1/2); h=1 on S_k | The phase is i and its square is −1; the corresponding torsion level divides N. For x=ι(a), act(1)x=ι(a)=x and act(hh′)x=ι(hh′a)=(act(h)act(h′))x. | Total complexity and restricted action laws follow. The laws assert nothing about extension choices away from S_k. | None |
| 4.14 angle, twist and matching | p=5,7 on y²=x³+1; ρ=−1; r=0 | At 5, θ=π/2 and 2√5 cos θ=0. At 7, original trace −4 and twisted y²=x³−1 trace 4; cos(θ+π)=−cos θ. With r=0 the independent family is empty, while the environment's rank remains ≥1. | Correct sign and quantifier distinction. Existence itself is T3, not inferred from these tests. | None |

Nonabelian groups, zero rings and nonreduced rings do not satisfy the stated abelian-group/field assumptions. No assertion was extended to those objects. The finite characteristic tests above use actual allowed fields. A missing continuity assumption on the gauge or on ν would change the intended objects: neither is supposed to be continuous, and the local frame definition supplies the holomorphic condition instead.

### Pinned-library and duplication audit

The relevant native declarations were opened at the pinned checkout. Paths in this table are library-repository relative. Line numbers record this review's pin; they are not proposed as enduring roadmap locators.

| Object | Declaration and opened location | What the pin supplies, and what remains here |
| --- | --- | --- |
| Circle norm, lift and grid | Mathlib `Analysis/Normed/Group/AddCircle.lean:70`, `Topology/Instances/AddCircle/Defs.lean:318`, `Topology/Instances/AddCircle/Real.lean:64`: `AddCircle.norm_eq`, `equivIco`, `ZMod.toAddCircle` | Native circle arithmetic; the two-coordinate grid and its specified Hamel pairing are the adapters here. |
| Open quotient | Mathlib `Topology/Algebra/Group/Quotient.lean:50`, generated additive `QuotientAddGroup.isOpenMap_coe` | Quotient openness, cited rather than rebuilt. |
| Character orthogonality | Mathlib `Algebra/Group/AddChar.lean:354`, `AddChar.sum_eq_ite` | Finite additive group and domain; the package specialises rows of a perfect alternating bicharacter. No characteristic-zero assumption is imported from the later converse. |
| Hamel projection input | Mathlib `LinearAlgebra/Dual/Lemmas.lean:210`, `Module.Projective.exists_dual_eq_one` | A functional on a projective module, applicable to ℝ over ℚ. The package's rational-valued projection then follows. |
| Native ℘ and total values | Mathlib `Analysis/SpecialFunctions/Elliptic/Weierstrass.lean:506`, `:584`, `:1076`: `weierstrassP_coe`, `derivWeierstrassP_coe`, `derivWeierstrassP_sq` | Zero values on the lattice and the differential equation off it. |
| θ₁ and its zeros | TauCeti `Analysis/SpecialFunctions/JacobiTheta/Basic.lean:86`, `:334`; `Periodicity.lean:150`; `Product.lean:240`, `:391`, `:398`; `LogDeriv.lean:403` | `jacobiThetaOne`, parity, lattice translations, zero set, simple zeros and sine product. The quotient normalisation has derivative one. |
| Lattice scaling and uniformisation | TauCeti `Analysis/Complex/UpperHalfPlane/PeriodPair.lean:95`, `:358`, `:362`, `:367`, `:376`; `Analysis/SpecialFunctions/Elliptic/Uniformization.lean:260`; `AdditionTheorem.lean:508`; `LatticeClassification.lean:292` | Period pair, homogeneity, nonzero discriminant, `weierstrassPointEquiv`, and `exists_g₂_g₃_eq`; cited rather than repeated as native theorems. |
| Equal x and two-torsion | TauCeti `Analysis/SpecialFunctions/Elliptic/AdditionTheorem.lean:491`; `Torsion.lean:51` | `weierstrassP_eq_weierstrassP_iff` off the lattice; `derivWeierstrassP_eq_zero_iff`, with the totalised zero also correct at the lattice. |
| ζ and the missing tangent case | TauCeti `Analysis/SpecialFunctions/Elliptic/Weierstrass/Zeta.lean:74`, `:144`, `:193`; `Weierstrass/Addition.lean:153`, `:275`; `Weierstrass/Sigma.lean:206`; `AdditionTheorem.lean:122`, `:307`, `:317` | ζ, oddness, quasi-periods, secant addition, sigma duplication and logarithmic derivative, ℘″. Existing secant addition requires unequal ℘ values, so it does not duplicate the added tangent-inclusive conjunction. |
| Classical theta-section carrier | TauCeti `Analysis/Complex/Theta/Sections.lean:55`, `:69`, `thetaSections` | Exactly an entire function and two automorphy equations. It does not contain the arbitrary-gauge plane sections or their explicit linear equivalence. |
| Simple-zero division | Mathlib `Analysis/Complex/RemovableSingularity.lean:60`, `Complex.differentiableOn_dslope` | Removability of the difference quotient on a neighbourhood; the nonzero derivative hypothesis makes the second quotient analytic. |
| Native curves and chord slope | Mathlib `AlgebraicGeometry/EllipticCurve/Weierstrass.lean:76`, `:131`, `:230`; `VariableChange.lean:57`; `Affine/Formula.lean:175`; `Affine/Point.lean:674` | `WeierstrassCurve`, Δ, map, variable changes, slope and `Point.add_some`. The slope branches distinguish tangent, secant and vertical lines. |
| Field transport of points | TauCeti `AlgebraicGeometry/EllipticCurve/Affine/Point/MapAlong.lean:243`, `:256` | `mapAlongHom` and its injectivity; used directly in 3.9(d). |
| ℂ_p | Mathlib `NumberTheory/Padics/Complex.lean:141`, `:199`, `:248`, `:252` | Completion carrier, extension of the ℚ_p norm, characteristic zero, algebraic closedness. These alone are not a statement of its cardinality. |
| Extension and fixed fields | TauCeti `FieldTheory/IsAlgClosed/Embedding.lean:159`, `exists_ringEquiv_extend`; `Automorphism.lean:170`, `:175`, `mem_range_algebraMap_iff_fixed` | Countable common ring and equal uncountable cardinality for extension; perfect base for fixed fields. The applications are in characteristic zero and meet these hypotheses. |
| Inertia | Mathlib `NumberTheory/RamificationInertia/Galois.lean:354`, `Ideal.card_inertia_eq_ramificationIdxIn` | The inertia-cardinality comparison; finite Galois number fields and their finite residue fields satisfy the hypotheses in 4.13(a). |
| Point counts and Hasse | TauCeti `AlgebraicGeometry/EllipticCurve/PointCount.lean:101`, `:115`; `HasseBound.lean:71`, `:83` | `frobeniusTrace` counts all projective points; its equality with the point-group count and the Hasse bound require ellipticity. The package keeps that restriction. |
| Twists and angles | TauCeti `AlgebraicGeometry/EllipticCurve/CharacterSum.lean:243`, `frobeniusTrace_quadraticTwistOf_zero_neg_div_four`; `FrobeniusAngle.lean:75`; Mathlib `Analysis/SpecialFunctions/Trigonometric/Inverse.lean:294`, `Real.cos_arccos` | Odd-characteristic twist trace; the package also has p∤ρ. The arccos identity requires an argument in [−1,1], supplied by Hasse. |

Searches were by objects as well as names: Hamel projections, bicharacters, theta sections and gauges, periodic zeta, seed subgroups, adequate fields, and tangent-inclusive ζ slopes. The open-roadmap search and the supplied package index were included. There is no second EllipticCurveEnvironments roadmap on main, no conflicting ownership of its new bundles, and no same fully qualified acceptance declaration in another read roadmap. Existing θ₁, ℘, sigma, point transport, classical theta sections and fixed-field results are imports or explicit comparisons, not new promises to implement those libraries again.

The closest-roadmap scopes were read on main and, for the four special-function roadmaps, also at pull request 6810. EllipticFunctionsLiouvilleTheory owns general elliptic functions, divisors and the ζ-slope addition; its §3.2 is a quotient-of-sigma product theorem, not factorisation of arbitrary-gauge sections. SpecialFunctionsJacobiElliptic owns the twelve Jacobi functions and their parameter transformations, and explicitly imports θ₁ and Weierstrass ζ. SpecialFunctionsLame owns Lamé equations and solutions. ImaginaryQuadraticClassNumber owns imaginary-quadratic specialisations and CM class-number comparisons. ThetaFunctionsAndUnitsOfCMLattices owns reduced theta and arithmetic CM constructions, not the arbitrary gauge and all-place bundles here. RankAndOrderOfVanishing, pull request 7620, owns the L-function/rank interfaces, with its joint statements explicitly treated as inputs; §5.3 is the downstream statement cited here. No dropped-id or conflicting-head case was found for this package.

Overlap check: read EllipticFunctionsLiouvilleTheory, SpecialFunctionsJacobiElliptic, ImaginaryQuadraticClassNumber, SpecialFunctionsLame, RankAndOrderOfVanishing, and ThetaFunctionsAndUnitsOfCMLattices across the closest-roadmap lists; general elliptic functions and the new ζ-slope law belong to EllipticFunctionsLiouvilleTheory, classical theta functions to SpecialFunctionsTheta, lattice uniformisation and the analytic pairing to ModularForms/ModularCurvesPartII, native analytic functions to Mathlib/Tau Ceti, CM specialisations to ThetaFunctionsAndUnitsOfCMLattices/ImaginaryQuadraticClassNumber, and rank/L-function joint statements to RankAndOrderOfVanishing. The arbitrary-gauge environment presentation belongs here.

### Supplier sections and order

Every cross-roadmap item in a `Needs` line was resolved below; separate rows also record the comparisons and the addition's inherited prerequisites. A layer reference with a descriptive section title was resolved to that exact section, rather than treated as permission to consume an entire unrelated layer.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3(d) | ModularCurvesPartII §1.5 | README line 280 | Yes | Formula at line 282 has the negative determinant sign; positive basis (1,τ). |
| 2.4(a) | SpecialFunctionsTheta §1.1 | README line 149 | Yes | Fourier definitions, π-period convention. |
| 2.4(a) | SpecialFunctionsTheta §1.2 | README line 171 | Yes | Entire dependence and parity for Im τ>0. |
| 2.4(a) | SpecialFunctionsTheta §1.3 | README line 189 | Yes | Integral lattice translations with the required multipliers. |
| 2.4(a) | SpecialFunctionsTheta §4.1 | README line 452 | Yes | Triple product. |
| 2.4(a) | SpecialFunctionsTheta §4.2 | README line 469 | Yes | Sine product, simple zeros, nonzero derivative at zero. |
| 2.4(c) | EllipticFunctionsLiouvilleTheory §2.1 | README line 219 | Yes | Entire lattice-periodic functions are constant, explicitly through native Liouville inputs. |
| 2.4(c) | EllipticFunctionsLiouvilleTheory §3.1 | README line 384 | Yes | ζ′=−℘, quasi-periods and the simple-pole expansion in its route. |
| 2.4(c) | EllipticFunctionsLiouvilleTheory §4.3 | README line 526 | Yes | Secant addition for unequal ℘ values. |
| 2.4(c) | EllipticFunctionsLiouvilleTheory Layer 4, chord law with ζ-slope | Addition §4.5 | Yes | The unit in `additions/eflt-zeta-slope-chord-law.md` supplies the tangent-inclusive statement. |
| 2.4(b),(d) | ModularForms §10D | README line 1182 | Yes | Uniformisation, variable-change comparison and lattice scaling at lines 1195–1203. |
| 2.4(b) | ModularCurvesPartII §1.1 | README line 160 | Yes | Native short lattice equation and nonzero discriminant. |
| 2.4(b) | ModularCurvesPartII §1.3 | README line 212 | Yes | Homogeneity with a nonzero complex scale. |
| 2.4(c), comparison | SpecialFunctionsLame §5.1 | Section and route opened | Yes | Oddness of native ζ is an input there; the package uses the pinned declaration directly. |
| 2.5, sign comparison | ModularCurvesPartII §1.4a | README line 254 | Yes | At line 268, the sign is (−1)^(a+b+ab). |
| 2.7(b) | EllipticFunctionsLiouvilleTheory §2.1 | README line 219 | Yes | Applied to an entire doubly periodic local expression. |
| 2.7, comparison | EllipticFunctionsLiouvilleTheory §3.2 | README line 435 | Yes | Sigma-quotient factorisation, distinguished from the section factorisation here. |
| 2.7, comparison | SpecialFunctionsTheta §1.5 | README line 235 | Yes | Characteristics in {0,1}; after scaling the variable by π these are half-integral characteristics. |
| 4.11(a) | DeligneWeightsAndPurity §0.5 | Main README line 181 | Yes | Countable embeddings into ℂ extend at continuum cardinality. |
| 4.11(a) | DeligneWeightsAndPurity Layer DWP.0, cardinality/extension/fixed-field section | §0.20 in pull request 9167, line 425 | Yes | Clause (v) provides #ℂ_p=𝔠. See C01. |
| 4.11, comparison | HeightsRationalPointsAndObstructions §§0.23–0.24 | README lines 440,452 | Yes | Canonical metrics and local Néron functions; no identification with δ,N is claimed. |
| 4.12, comparison | HeightsRationalPointsAndObstructions §0.19 | README line 396 | Yes | Néron–Tate height, explicitly not imposed as the base's height. |
| 4.12(a), route | DeligneWeightsAndPurity §0.20(vii) | Pull request 9167, line 429 | Yes | Perfect-base fixed field, also already supplied by the cited native theorem. |
| 4.13(d) | DeligneWeightsAndPurity §0.5 | Main README line 181 | Yes | Applies to countable K. |
| 4.13(d) | DeligneWeightsAndPurity Layer DWP.0, cardinality/extension/fixed-field section | §0.20 in pull request 9167, line 425 | Yes | Clauses (v)–(vii); field cardinalities and perfectness meet their hypotheses. |
| 4.14(e) | EllipticCurves Layer 3 | README line 834 and Hasse target | Yes | Hasse for elliptic finite-field models; all required hypotheses follow from p outside 𝔅. |
| EFLT addition 4.5 | EllipticFunctionsLiouvilleTheory §§2.1,3.1,4.3 | Main locations above | Yes | Liouville, quasi-periods and secant addition support the extension and derivative route. |

The added unit is in the correct supplier and layer. Main's last unit there is 4.4, so 4.5 is available; existing numbering and text need not change. Its statement uses an arbitrary period pair, not the consumer's normalised special case. The fourth identity is the derivative of the first on the stated open set, with derivative of m equal to 2(℘(z)−℘(z+w)); the secant formulas extend to the allowed tangent points. The alternative sigma-duplication argument uses existing native identities and does not assume the desired result. The standalone declaration was appended to a review copy of the supplier's main acceptance file and elaborated successfully.

The dependency and section commands completed successfully, with these outputs:

```text
depcheck: 154 roadmaps, 797 edges, 0 problem(s)
sections: 0 finding(s) against 3388d22e5af6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There was no UPWARD or CYCLE line. The earlier-owner resolution of the filed GlobalAndLocalRegisters addition is explicit in its own §1.1 and ownership paragraph: `TauCetiRoadmap/GlobalAndLocalRegisters/README.md`, lines 75 and 602, place clauses (v)–(vii) in DeligneWeightsAndPurity §0.20. This package therefore follows the same material to its owner instead of depending on the later GlobalAndLocalRegisters roadmap. The open revision is the exception recorded in C01, not an unowned prerequisite or an unwritten supplier gap.

### Lean acceptance and downstream use

`lake env lean` on `packages/EllipticCurveEnvironments/Suggested.lean`, run from the pinned content checkout, exited successfully. Only the seven expected declaration-uses-`sorry` warnings occurred. No Tau Ceti object import needed rebuilding. A second elaboration with `#check @name` for all 38 declarations verified the explicit signatures; no section hypothesis disappeared. In particular β is retained for sections, factorisation, comparison, metrics and bases, while the coordinate and fitting declarations genuinely do not depend on β.

| Headline | Acceptance declaration | Probe and comparison |
| --- | --- | --- |
| Perfect grid pairing and standard-point formula | `gridPairing_perfect`, line 102 | All six clauses are present, with n≥1 and membership hypotheses. |
| Factorisation of nonzero sections | `ThetaData.exists_factorization`, line 212 | Includes d=n, c≠0, integral l, label sum and equality of functions. |
| Classical theta-section comparison | `ThetaData.linearEquiv_thetaSections`, line 224 | Concrete ℂ-linear equivalence plus its value formula, not merely equal dimension. |
| Existence of fitted trivial-gauge data | `exists_thetaData_fitsCurve`, line 259 | Integral discriminant condition and triviality on every pair. |
| Fitted model is the complex point group | `ThetaData.FitsCurve.exists_addEquiv_point`, line 266 | Additive equivalence, with specified nonzero coordinates; zero is preserved by the equivalence. |
| Torsion ζ-equivariance | `ThetaModel.periodicZeta_act`, line 290 | Actual periodicZeta and actual model action, with finite additive order. |
| Base rank and rational seeds | `ThetaBase.rank_bound`, line 389 | Injective rational-point homomorphism with matching coordinates, and r ℤ-independent points. |
| Analytic Weil comparison | Module docstring, lines 46–48 | Named as unavailable on the pinned analytic-pairing carrier; ModularCurvesPartII §1.5 remains its provider. No substitute theorem is inserted. |
| Environment existence | Module docstring, lines 44–45; README 4.14(d) | Deliberately a T3 proposition rather than a theorem this roadmap undertakes to prove, exactly as filed. Its omission is not a missing promised proof. |

Every one of the seven admitted theorems was tried with closing `simp`, `rfl` and `infer_instance` probes on a copy. None closed. The supplier addition was subjected to the same probe and also did not close. Reading the relevant single-library-lemma candidates in the preceding audit shows why no direct `exact` replacement applies: native factorisation, uniformisation or theta sections use different carriers, and the native ζ addition omits tangency. No boundary-case, Check-only, definitional or one-tactic theorem remains as padding. The acceptance definitions are used by these headlines; their structures bundle native objects and explicit laws rather than replacing missing mathematical conditions with arbitrary propositions.

Three short downstream elaboration probes also passed: extracting the explicit classical-theta equivalence, extracting the fitted complex-point additive equivalence, and extracting the independent rational-point family. They required the explicitly stated β, fitting hypothesis and base respectively; no extra topology, smoothness instance or hidden field hypothesis was needed. For example the last probe was:

```lean
example (β : HamelProjection) (B : ThetaBase β) :
    ∃ P : Fin B.rank →
      (shortWeierstrass (B.model.a : ℚ) (B.model.b : ℚ)).toAffine.Point,
      LinearIndependent ℤ P := by
  exact B.rank_bound.2
```

Downstream use: theta sections and their factorisation, 7 clauses: arbitrary θ-data → 2.5; β and phase → 1.3; degree and label → 2.5; local holomorphy → 2.5; simple-zero division → 2.7(a); nonzero factorisation with integral correction → 2.7(b); explicit native theta comparison → 2.7(d) and `TauCeti.thetaSections`.

Downstream use: a short integral curve presented on the torus with rational seeds, 7 clauses: a,b and nonzero discriminant → 3.9(a); fitted data → 3.10(b); specified complex group equivalence → 3.10(a); coordinate action → 3.10(c); torsion ζ-equivariance → 3.10(d); fixed seed coordinates and embedding → 4.12(a) and native fixed fields; r independent rational points → 4.12(a) and the Euclidean density clause.

Downstream use: the environment-existence input to the arithmetic joint statement, 9 clauses: admissible W → 4.14(c); r and independent rational family → 4.14(d); positive-rank base → 4.12; all places and metrics → 4.11; auxiliary prime/radicand/bad set/constants → 4.12; adequate fields and every exponent → 4.13(b); adequacy for all k≥C → 4.13(c); rank-zero versus untwisted matching and trace equalities → 4.14(b),(e); existence proposition → 4.14(d), preserved as T3, with source term EC/Existence.lean and consumption by OAI26lib `arithmetic_of_window`. This check establishes that the stated input is specified, not that the package proves its existence.

### Filed-text comparison

All references in this table are to the filed text of board issue 41709. The numbered remarks promoted to clause letters keep their mathematics and their status; their promotion is not a change to a filed theorem.

| Filed section | Package location | Comparison |
| --- | --- | --- |
| §1 | 1.1 | Reworded; all four clauses, total division and T1 retained. |
| §2 | 1.2 | Reworded; definition, perfectness, product and three orthogonality identities retained; native orthogonality cited. |
| §3 | 1.3 | Reworded; explicit β retains the chosen projection as a specialisation; analytic-pairing remark is clause (d). |
| §4 | 2.4 and EFLT addition 4.5 | Cited at the native/supplier owners in the same normalisation; the proposed addition is the same general statement under its available supplier id. |
| §5 | 2.5 | Reworded; gauge, frames, local expression, regularity and comparison sign retained. |
| §6 | 2.6 | Reworded; degrees, labels, scalar ranges and simple-zero derivatives retained. |
| §7 | 2.7 | Reworded; factorisation including degree zero retained, and the existing comparison remark is clause (d). |
| §8 | 3.8 | Reworded; all coordinate, derivative and chord clauses retained with their exclusions. |
| §9 | 3.9(a)–(e) | Reworded; native curve datum, transport and comparison retained. The integral form stays beside the additional field-coefficient form (f). |
| §10 | 3.10 | Reworded; fitting, trivial gauge, action and torsion ζ-equivariance remain T1. |
| §11 | 4.11 | Reworded; all-place metrics and bad-prime count retained. The filed supplier addition follows its transferred ownership to DWP §0.20. |
| §12 | 4.12 | Reworded; all constants and field conditions retained; filed rank remark becomes (a), with the same conclusion. |
| §13 | 4.13 | Reworded; the chosen auxiliary point is explicit job data, and extension statements hold for each admissible choice. Choosing one recovers the filed object and every filed law; the field-supplier citation follows the same transfer as §11. |
| §14 | 4.14 | Reworded; exact admissibility, independent family and matching quantifiers retained. The existence statement remains T3 and the source's chosen-β proof status is explicitly preserved. |
| §15 | Relation to the manuscript | Moved and reworded; all eight differences and the exclusion of transfer estimates retained, with printed locators. |

Filed text: 15 sections compared; departures: none.

### Beyond the filed text

The additions are explicit native acceptance definitions and headline signatures, the general field-coefficient extension 3.9(f), extra convention and negative-control Checks, fuller consistency consequences in 4.11(d), the explicit parameterisation of choices, and detailed native supplier names. The analytic Weil, classical theta, point-group and rank comparisons were already filed as remarks; giving them clause letters does not invent new ownership. The supplier addition is the filed ζ-slope request realised as §4.5. The original integral statements remain present beside the generalisation.

### Wording, organisation and research scope

The fourteen sampled source-locator passages were compared with the formal modules. Five additional passages were compared: the overview's description of the arithmetic input against HW; the convention on choices against Atlas and Job; the factorisation docstring against Factor; the action docstring against Model; and the manuscript-comparison paragraph against OAI26BSD §3.2. No copied expository passage, table, figure or sequence of exercises was found. Shared expressions are mathematical formulas, declaration locators and standard names. The numerical checks are reproduced computations, not a copied data table.

OAI26lib is the dominant source. Its module arrangement was inspected as its contents structure: Torus/Phase underpin Theta/Section/Sigma and then Division/Factor; Coord/Curve/Model provide the geometric interface; Atlas packages the later arithmetic data. The roadmap's four layers collect these by the objects needed for the final environment, rather than making a chapter-per-layer transcription. The `Needs` lines force phase before sections, section calculus before factorisation, coordinates before the model, and the model before metrics and bases. Curve comparison is an independent native-field component placed alongside coordinates. The manuscript's §§3.2–3.3 have a different organisation, and its estimates are explicitly excluded.

Source independence: 19 passages compared with 2 sources, no copied exposition found; largest share OAI26lib, 14 of 15 section-level source-locator blocks (the fourteen numbered sections versus the manuscript-comparison section); source module contents and manuscript contents compared: the mathematical dependency grouping is independent.

Research link: The objects are the elliptic input to OpenAI's 2026 formal arithmetic joint statement: OAI26lib `arithmetic_of_window` consumes environment existence, and the README connects that input through Parts II–III to rank, zeros and Tate–Shafarevich statements. OAI26BSD §§3.2–3.3 supplies the manuscript comparison, not a replacement proof of the environment laws.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the unrefereed OpenAI mathematics collection's objects and formal results. The subject is arithmetic and complex geometry. The cited EC modules carry the central notions; the additional comparisons use native theta, elliptic-curve and field theory. The lowest layer starts with the pinned circle and period-pair APIs.

## Not verifiable

- The OpenAI development was read as source, not built or kernel-audited with its transitive dependencies. The closed existence term and its exact type were inspected; this review does not certify the collection's top arithmetic theorems. The roadmap does not purport to prove those results.
- EC/Monomial.lean could not be retrieved because the authors' endpoint returned HTTP 503. It is described only as a proof tactic and is expressly not a source of a mathematical target here. All target-bearing sampled modules were readable; no missing reference blocks this verdict.
- The eventual port's description does not yet exist in the reviewed package. C01 records the necessary revision ordering without claiming to have checked a future description.
- Automated near-match searches were partly unavailable. The duplication conclusions above rest on opened pinned files and object searches, not on treating unavailable search results as empty.

Automatic checks set aside as false positives: the unresolved EFLT §4.5 citation is supplied by the reviewed addition; the twelve flagged own identifiers resolve in `Suggested.lean`. No dependency-cycle or section-check result was set aside.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "3fd6214413b2954339ec29f660f4e2475d8073b9", "job": "REV-PKG-EllipticCurveEnvironments", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
