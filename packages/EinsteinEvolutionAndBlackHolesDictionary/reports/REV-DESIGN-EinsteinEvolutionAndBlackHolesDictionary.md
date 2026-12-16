<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35638#issuecomment-7755850704 -->
Review (claude) of 6584197

Verdict: needs_changes

**Source independence:** 10 passages compared with 9 sources (Hin18 §3.1–§3.2, Hin26 §3, RSR23 Definition 1.1, Sbi16 Definitions 2.1–2.2, Sbi26 Definition 1.1 and §2.1.2, AKU26 §2.1.1 and Definition 2.4, Daf05 §3, Kom13 p. 7, Luk18 p. 2, Luk12 §2.3), none shared beyond formulas and standard terms (longest run five words, "time orientation preserving isometric embedding"); largest share AKU26 and Hin18, 3 of 14 locators each; contents compared with AKU26 (§1 introduction, §2 preliminaries, §3 onwards the proof): independent, the six layers correspond to no run of its sections.

**Research link:** the README's list of consumers and the texts read: the vocabulary of Angelopoulos–Kehle–Unger (2026), Chen–Klainerman (2026), Hintz (2018, 2026), Hintz–Vasy (2018), Dafermos–Luk (2025), Rodnianski–Shlapentokh-Rothman (2023), An (2025), Luk (2018), Sbierski (2026) and Kommemi (2013) on stability of black holes, horizons, naked and weak null singularities.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The escape region of the spherically symmetric theorems, the causal past of the chart's null infinity, is not one of the three forms of 5.3, and form (c) is a different set

   A reader who wants to state the theorems this dictionary is written for (completeness of null infinity in Dafermos 2005, Kommemi's boundary characterisation, part (i) of Theorem I of Angelopoulos–Kehle–Unger) needs the set `J⁻(ℐ⁺_Q) ∩ Q`, with `ℐ⁺_Q` the null infinity of the chart defined in 5.1. Section 5.1 defines `ℐ⁺_Q`, but 5.3 (lines 910–915) offers only a conformal completion (a), an open exterior (b) and the function form (c), and nothing is built from `ℐ⁺_Q`. The text then points the spherical sources at form (c): the last Check of 5.3 says form (c) is "as in Dafermos 2005 §3" (lines 949–951), and 6.1 says the restricted form "for E the escape region of form (a) or (c)" is "that of Christodoulou and Kommemi" (lines 1004–1009). Those sources use the past of `ℐ⁺_Q`: Daf05 lines 155–170 define `U`, `v*(u)` and `ℐ⁺` exactly as 5.1 does and §5.4 (lines 412–415) works on `J⁻(ℐ⁺) ∩ Q⁺`; Kom13 line 314 restricts the affine length to `J⁻(ℐ⁺) ∩ Q⁺`.

   The two sets differ. Take `Q = (0,1) × (0,1)` with `Ω = 1` and `r(u,v) = 1 + v/(1 − u)`, and `M = Q × S²` with `−du dv + r²γ` (a spherically symmetric spacetime by the product Check of 2.1). For each `u`, `sup_v r(u,v) = 1 + 1/(1 − u) < ∞`, so `U = ∅`, `ℐ⁺_Q = ∅` and `J⁻(ℐ⁺_Q) = ∅`: in the sources' sense everything is black hole. But along the ingoing ray through any point, `r = 1 + v/(1 − u′) → ∞` as `u′ → 1`, so form (c) gives `E = M` and no black hole. When `Q` is order-convex in the plane, `J⁻(ℐ⁺_Q) ∩ Q` is contained in the form-(c) region, and it can be strictly smaller, so "E-complete" and "not E-complete" (5.2, 6.1) change meaning with the choice: completeness for the sources' region implies it for form (c), not conversely.

   The smallest change: add a fourth form to 5.3, for a spherically symmetric spacetime with `ℐ⁺_Q` as in 5.1, `E = π⁻¹{(u,v) ∈ Q : u ≤ u′ and v ≤ v*(u′) for some u′ ∈ U}` (extended over the centre), prove that it is a past set, contained in form (c) for the area radius when `Q` is order-convex, and attribute the Dafermos and Kommemi statements (the Check of 5.3, the restricted form of 6.1, the E-completeness of 5.2) to it rather than to form (c). The instance above then gives `E = ∅`, as the sources have it, and is worth keeping as a Check separating the two forms.

2. **F02** (P2) The rescaling law of 5.2 is false unless the level spheres are kept: the transversal direction depends on the foliation, not only on the scale of L

   In 5.2 (lines 882–884) the text proves: if `(H, fL, s′)` is another such structure with `f` positive, continuous and constant along generators, then `L̲` becomes `L̲/f` and lengths scale by `f`, so completeness does not depend on the choice. An implementer would try to prove this and cannot. `L̲` is defined as the null field normal to the spheres `S_s`, and a second structure has its own spheres. On the Minkowski cone `H = {t − r = u₀}` take `f = 1` and `s′ = r + c(ω)` with `c` a non-constant smooth function on `S²`: this satisfies every clause of the definition (`L(s′) = 1`, each generator meets each level set once, the level sets are spheres whose area radius tends to infinity). In the coordinates `(u, r, ω)` with `g = −du² − 2du dr + r²γ`, the transversal field for the spheres `{r = s′ − c(ω)}` is `L̲′ = 2∂_u + b∂_r − (2/r²)∇c` (from `g(L̲′, X − dc(X)∂_r) = r²γ(Y, X) + 2dc(X) = 0`), which is not `L̲/f = 2∂_u − ∂_r`: it has an angular part wherever `dc ≠ 0`. The same happens for `s′ = s/f` with `f` non-constant across generators, since the level sets `{s = f(ω)s′}` are different spheres.

   The statement is true, with the proof given, when the spheres are the same: `f` a positive constant and `s′ = s/f + c` with `c` constant. That is also all the last Check of 5.2 uses (replacing `L` by `2L`). Either state it in that form, or state as a definition-level remark that completeness is relative to the structure `(H, L, s)` and keep the constant rescaling as the invariance; the counterexample above is a natural negative-control Check.

3. **F03** (P2) The reconstruction statement of 4.3 fails on the section's own Minkowski data: a reduced development over a closed rectangle has boundary faces that a characteristic development may not have

   The reconstruction bullet of 4.3 (lines 759–763) says that for a reduced development with `e = p = 0`, `Q × S²` is a characteristic development of the bifurcate data it induces. A characteristic development (lines 729–737) is a manifold with corners whose boundary is `{u = 0} ∪ {u̲ = 0}`, and bifurcate data live on half-open pieces `[0, u̲₁) × S` and `[0, u₁) × S`. Reduced data live on the closed rectangle `R = [u₀, u₁] × [v₀, v₁]` and `Q` is only relatively open in `R`. In the Minkowski Check (lines 778–780) `Q_max = R`, so `Q × S² = [−2, u₁] × [2, v₁] × S²` has the two further faces `{u = u₁}` and `{v = v₁}`, which lie in neither `{u = 0}` nor `{u̲ = 0}` after the shift, and the data it induces sit on closed intervals. So the conclusion fails for the first example the section computes.

   The smallest change is in the statement: assert it for `Q` with the far edges removed, `Q ∖ ({u = u₁} ∪ {v = v₁})`, whose induced data are on `[0, u₁ − u₀) × S²` and `[0, (v₁ − v₀)/4) × S²`; on the Minkowski data this gives `[−2, u₁) × [2, v₁) × S²`, whose boundary is exactly the two initial cones. (Taking the rectangles half-open from the start, with `u₁`, `v₁` allowed to be infinite as in Proposition 2.6 of Angelopoulos–Kehle–Unger, would do the same.)

4. **F04** (P2) "Null for Λ = 0" in the causal-type statement of 5.1 needs N ≥ 3

   The bullet "Causal type from curvature" of 5.1 (lines 826–829) uses `R_g = 2NΛ/(N − 2)` for a spacetime "of dimension N", and the Conventions allow `N ≥ 2`. For `N = 2` the quotient is undefined and the conclusion is false: `G` vanishes identically, so two-dimensional de Sitter space `−dt² + cosh²t dθ²` solves the vacuum equation with `Λ = 0`, while its completion with `Ω = cos T` has `g̃⁻¹(dΩ, dΩ) = −sin²T = −1` at the boundary, which is spacelike. (The conformal law itself is fine there: `Ω²R̃ + 2Ω∇̃^μ∇̃_μΩ − 2g̃⁻¹(dΩ,dΩ) = 0 + 2cos²T + 2sin²T = 2 = R_g`.) SemiRiemannianFoundations §2.5 states `Ric = (2Λ/(d − 2))g` for `d ≥ 3` only. Add `N ≥ 3` to the second and third sentences of the bullet; the transformation law may stay for all `N`.

**Summary.** The design is careful and almost all of its formulas survive recomputation, but four statements need repair before it is accepted. The escape region that the spherically symmetric theorems use (the causal past of the null infinity of a double-null chart) is not among the three forms of 5.3, and the form offered in its place is a different set; the rescaling law of 5.2, the reconstruction statement of 4.3 and the causal-type statement of 5.1 each fail on an instance given below. There are also nine small corrections and four format notes, none blocking.

## C01 — The Check on Minkowski space minus J⁺(0) in 5.3 cannot show that neither clause implies the other

In that Check (lines 946–948) both clauses fail: `B = ∅` and `ℐ⁺` is incomplete. An instance on which both are false tests neither implication. What it shows is that incompleteness of `ℐ⁺` does not produce a black-hole region. Independence needs two instances: Minkowski space (complete, `B = ∅`) and one with `B ≠ ∅` and `ℐ⁺` not E-complete. Reword the last sentence to what the example shows.

## C02 — The second sentence of "Restriction" in 4.1 only ever applies to U = Σ

Lines 622–624: an open `U ⊆ Σ` whose induced metric is complete is closed in the connected `Σ` (a curve of finite length leaving `U` would give a Cauchy sequence of `U` with no limit in `U`), so `U = Σ` and the sentence asks an implementer for nothing. If data on the complement of a compact set are meant (as for exterior regions), the completeness clause of the definition of asymptotic flatness has to be relaxed for them; otherwise drop the sentence.

## C03 — The route of 3.1 cites Hintz 2018 §3.2 for a computation that is not there

Line 370 says the Ricci tensor in Carter's coframe "is a standard computation (Hintz 2018 §3.2)". That section (Hin18 lines 1406–1436) recalls the metric (3.19), the potential and the charge integral, and refers to Podolský–Griffiths for the solution; it computes no Ricci tensor, and it takes `Λ > 0`. The locator supports the form of the metric, the factor `(1 + Λa²/3)²Q²` and the Gauss charge, which is how it should be cited; the field equations for all `Λ` with `Ξ > 0` need their own source or the computation as the route.

## C04 — Definition 3.1 of Hintz 2018 has a second clause that 3.5 leaves out

Lines 540–541 call the parameters non-degenerate "when both are simple (Hintz 2018 Definition 3.1)". The definition (Hin18 lines 1238–1242) also asks that `r⁻²μ` have a unique non-degenerate critical point between the two roots. The end of the proof of Proposition 3.2 (lines 1322–1326) shows that this follows from the first clause for `M > 0`, since `−(r⁵/2)(r⁻²μ)′ = r² − 3Mr + 2Q²`, so the two notions agree there; say so in a clause, since 3.5 allows `M ≤ 0`.

## C05 — Nine sections give no source locator for what they define

Sections 1.1, 2.2, 3.4, 4.1, 5.1, 5.2 and 5.4 cite no source at all, and 6.1 and 6.2 name An, Rodnianski–Shlapentokh-Rothman, Kommemi, Christodoulou and Sbierski without a locator, so a reader cannot find the definition being formalised. The plan records a locator for each (for instance Definition 1.1 of Rodnianski–Shlapentokh-Rothman for 5.2 and 6.1, §3 of Dafermos 2005 for the spherical null infinity of 5.1, §2.1.2 of Sbierski 2026 for 6.2(a), (2.19) of Angelopoulos–Kehle–Unger for 5.4); I checked those four against the texts and they are right. Put them in parentheses at the definitions.

## C06 — "The filing" is cited twice and is no source a reader has

The Conventions (line 95) say "the filing's Q is Ξe" and the charge Check of 3.1 (line 389) says "the filing's form would put 1 in place of 9/16". No document of that name is in the references. Say what the alternative normalisation is (the form with `e²` rather than `Ξ²e²` in `Δ_r`, whose charge parameter is `Ξ` times the Gauss charge) and drop the word.

## C07 — The asymptotics Check of 3.4 holds at a root at the lower end of the interval only

Line 522 says `r_* → −∞` at a simple or double root. For a root at the upper end the sign is the other one: on the de Sitter static patch `D = 1 − r²` on `(0, 1)`, `r_* = artanh r → +∞` at `r = 1`. Say "at a root at the lower end of `I` with `D > 0` on `I`", and add the cosmological case if wanted.

## C08 — Several Checks use sections their Needs lines do not list

The Checks of 2.1 use 3.5, those of 2.2 use 3.4 and 3.5, those of 5.1 use 3.4, and those of 5.2 use 3.2 and 3.4 (the Schwarzschild computation that is the third headline statement). None creates a cycle; list them as "(Checks)" as 1.1 and 5.3 already do.

## C09 — The charge bullet of 3.1 names the orientation of the sphere but not of the spacetime

The Conventions promise that every charge formula names its orientation. Line 358 orients the spheres by `dθ ∧ dφ`; the sign of `⋆F` also needs the spacetime orientation (`dt ∧ dr ∧ dθ ∧ dφ`, as 3.5 has it), in particular on blocks with `Δ_r < 0` and on `r < 0`.

## N01 — In 4.3 (line 733) "with θ constant along the null generators" uses a θ that is not defined there; say that ι maps each `[0, u̲₁) × {x}` onto a null generator.

## N02 — In 5.1, "∂⁺M̃ is future null infinity ℐ⁺ where g̃⁻¹(dΩ, dΩ) = 0" can be read as a subset or as a condition on the whole boundary; and the Schwarzschild Check says "U is all of ℝ" for the chart `ũ = arctan(t − r_*)`, whose range is `(−π/2, π/2)`.

## N03 — In the Reissner–Nordström Check of 4.1, "E of length |e|/r² … with κ = 1 after the rescaling" reads as if `|E| = |e|/r²` at `κ = 1`; the scalar curvature `2e²/r⁴` equals `κ|E|²` with that length at `κ = 2`, and `|E| = √2|e|/r²` at `κ = 1`. The instance of 4.1 allows any κ, so the Check can simply say κ = 2.

## N04 — In 2.2, "f, h strictly increasing" should be "with positive derivative" (a strictly increasing smooth map with a critical point is no chart).

## Questions for the author

- The sign of the field in (2.3) of Angelopoulos–Kehle–Unger could not be read in the text I have (it is recognised by OCR). Does their `e` have the sign of the Gauss charge of 1.2, as Kommemi's `Q_e` does not?
- The planned section WaveEquationsOnLorentzianManifolds §10.4 states Maxwell's equations on spacetimes that need not be globally hyperbolic, while that roadmap's scope excludes "waves on spacetimes that are not globally hyperbolic, beyond the local theory". The planned content is pointwise and local algebra, so I see no conflict; would a sentence in the unit saying that it asserts no solution theory make this plain to its readers?

## Verified sound

**Supply direction.** Output of the dependency check: `candidate: EinsteinEvolutionAndBlackHolesDictionary is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary (the intake inserts it when its design is accepted)` and `depcheck: 35 roadmaps, 133 edges, 0 problem(s)`. No UPWARD or CYCLE line. All five suppliers (LorentzianGeometry, SemiRiemannianFoundations, EinsteinConstraintEquations, PositiveMass, WaveEquationsOnLorentzianManifolds) are on main; no supplier is on the list of roadmaps never to cite. The layer order 1 → 6 is forced by the dependency lines (2 needs 1.2; 3 needs 1.2 and 2.2; 4 needs 2.2; 5 needs 2 and, for its Checks, 3; 6 needs 4 and 5). No layer is named after a source's chapter, and the README does not say it follows a source.

**The planned supplier addition** (Maxwell's equations without global hyperbolicity, WaveEquationsOnLorentzianManifolds, end of Layer 10). Layer 10 on main ends at §10.3 and the README of that roadmap mentions no 10.4, so 10.4 is the next free id. Nothing on main or at an open head states Maxwell's equations or the Maxwell tensor on a spacetime that is not globally hyperbolic (§10.1–§10.2 of that roadmap carry the layer's standing hypothesis; GeometricWaveEquations and RelativisticQuantumFieldTheory are on Minkowski space). The statement is in the supplier's generality (`N ≥ 2`, any current `j`) and I recomputed it: with `(δF)_ν = −∇^μF_μν = j_ν` and `dF = 0`, `∇^μT_μν = −F_ν{}^α j_α + (F^{μα}∇_μF_να − ½F^{αβ}∇_νF_αβ) = −F_να j^α`; the trace is `(1 − N/4)F_αβF^αβ`; for `N = 2`, `F = f dt ∧ dx` gives `T = −(f²/2)g`, trace `−f²`, and `T(X, Y) = −(f²/2)g(X, Y) ≥ 0` for future causal `X, Y`. Its only source locator (Hawking–Ellis, Chapter 4) is one §10.2 of the supplier already gives. The addition is to be written at the package stage; the README has no gap token and no "must provide" line.

**Library names at the pins** (13 of 13 found): `Matrix.specialOrthogonalGroup` (Mathlib/LinearAlgebra/UnitaryGroup.lean), `Manifold.IsSmoothEmbedding` (Mathlib/Geometry/Manifold/SmoothEmbedding.lean), `modelWithCornersEuclideanHalfSpace` (Mathlib/Geometry/Manifold/Instances/Real.lean), `intervalIntegral.integral_eq_sub_of_hasDerivAt` (Mathlib/MeasureTheory/Integral/IntervalIntegral/FundThmCalculus.lean), `LocallyLipschitzOn` (Mathlib/Topology/EMetricSpace/Lipschitz.lean), `MeasureTheory.MemLp` (Mathlib/MeasureTheory/Function/LpSeminorm/Defs.lean); `TauCeti.Manifold.LorentzianMetric` (TauCeti/Geometry/Manifold/Lorentzian/Basic.lean, with `k : ℕ∞ω`, so `k = 0` is a continuous metric as the contract says), `TauCeti.Manifold.LorentzianMetric.TimeOrientation` and `.TimeOrientation.IsFutureCausal` (…/Lorentzian/TimeOrientation.lean), `TauCeti.Manifold.ContMDiffNondegenerateMetric.IsExtension` and `.IsInextendible` (…/NondegenerateMetric/Extension.lean; the definition quantifies over connected Hausdorff targets of the same model and does not include second countability), `.warpedProdTangentSpace` (…/NondegenerateMetric/WarpedProd.lean), `TauCeti.sphereRoundMetric` (TauCeti/Geometry/Manifold/Riemannian/Sphere/Basic.lean), `TauCeti.minkowskiForm` (TauCeti/LinearAlgebra/BilinearForm/Lorentzian/Minkowski.lean). `FiniteEndedAE` is PositiveMass §0.1's name, as cited. The README attributes no backticked name to itself.

**Duplication audit.** Searched main and the open heads for Kerr, Reissner–Nordström, Hawking mass, null infinity, black-hole region, event horizon, maximal development, Einstein–Maxwell, Einstein–scalar, tortoise and Eddington–Finkelstein coordinates, radiation field, naked singularity, conformal completion, spherically symmetric spacetime, characteristic data. On main only the suppliers mention them, each as something left to a consumer (LorentzianGeometry's scope leaves matter models, maximal developments, null infinity, black-hole regions and families beyond Schwarzschild to roadmaps that consume it; EinsteinConstraintEquations leaves the Cauchy problem and the Kerr family; WaveEquationsOnLorentzianManifolds leaves black-hole spacetimes). The objects this design shares with them are cited, not restated: the Schwarzschild exterior and de Sitter space (LorentzianGeometry §2.2), the constraint map and the scalar and Maxwell sources (EinsteinConstraintEquations §1.1, §11.1, §11.3), asymptotically Euclidean ends (PositiveMass §0.1), the Penrose compactification and the Minkowski radiation field (WaveEquationsOnLorentzianManifolds §11.2–§11.3; 5.4 defines the general notion and recovers that one as a Check). Three open roadmaps with nearby titles were read: CosmologyFLRW owns scale-factor equations only and leaves the Robertson–Walker metric to LorentzianGeometry; HorizonThermodynamicsAndUnruh owns Rindler and area-law identities and defines no horizon of a spacetime; GravitationalLensing owns planar lens maps. No overlap report entry needed action (no other pull request changes this roadmap, no cited id is dropped, no second copy).

Overlap check: read LorentzianGeometry, WaveEquationsOnLorentzianManifolds, EinsteinConstraintEquations, SemiRiemannianFoundations, CompressibleEulerEquations, CompressibleEulerEquationsPartII, CosmologyFLRW; shared objects and owners: Schwarzschild exterior, de Sitter and anti-de Sitter models, causal theory and double null foliations (LorentzianGeometry); constraint map and matter sources of data (EinsteinConstraintEquations); Maxwell's equations and tensor, Penrose compactification, Minkowski radiation field (WaveEquationsOnLorentzianManifolds); warped products and extensions (SemiRiemannianFoundations); developments of Euler data (CompressibleEulerEquations, compared only). Each is cited here and owned there; nothing has two owners.

**Sources.** Read at their locators, for the fifteen sampled targets: Hin18 (1.1), (3.2)–(3.4), Definition 3.1, Proposition 3.2 and its proof, (3.19) with the potential and the charge integral; Hin26 §3 (metric, `b > 0`, Kerr-star change, Theorem 3.4 and the paragraph after it); CK26 §2.3.2 and (2.10), Definitions 3.9–3.10; Vis07 (3), (32)–(34); HV18 (3.1); Kom13 (2)–(3), (14)–(16), (18)–(21), p. 7; Daf05 §1.2 (1)–(4), §3, §5.4; AKU26 §2.1.1, (2.1)–(2.3), Definition 2.1 and (2.9), (2.19), (2.26)–(2.27), Lemma 2.2, Definition 2.4, Propositions 2.5–2.6, Remark 3.1; SRVdM26 (1.1), (1.4); Luk12 (3), the null structure equations, §2.3 (8)–(11); Sbi16 Definitions 2.1–2.2, Theorem 2.8, Lemma 3.1, Corollary 3.2; Sbi26 Definitions 1.1–1.2, §2.1.2; RSR23 Definition 1.1; Luk18 p. 2; An25 (1.1), the Hawking mass in §2.3. Every locator in the README text resolves and supports what it is cited for, with the two exceptions in C03 and C04. No locator was flagged by the author as unverified.

**Downstream use.**

- Downstream use: Theorem I(i) of Angelopoulos–Kehle–Unger (for the maximal development of spherically symmetric characteristic data, null infinity is complete and its causal past is bounded by an event horizon), 6 clauses: the Einstein–Maxwell–scalar system → 1.2; characteristic data and `Q_max` → 4.3 (existence outside the roadmap, stated so); null infinity of the chart → 5.1; completeness → 5.2, spherical case; the causal past of that null infinity → no provider (R01); event horizon → 5.3, boundary of the escape region.
- Downstream use: "contains a naked singularity" in Definition 1.1 of Rodnianski–Shlapentokh-Rothman, 5 clauses: asymptotically flat null hypersurface → 5.2; transversal field with `g(L, L̲) = −2` → 5.2 (made unique by normality to the spheres); bounded affine lengths → 5.2; maximal globally hyperbolic development → 4.2; complete data → 4.1 and 6.1(b).
- Downstream use: the event horizon as the boundary of the causal past of null infinity for perturbations of Kerr and Kerr–Newman (Definitions 3.9–3.10 of Chen–Klainerman; Theorem 3.4 of Hintz 2026), 4 clauses: the Kerr and Kerr–Newman metrics in horizon-regular coordinates → 3.2, 3.3; future null infinity → 5.1, conformal completion; its causal past → 5.3(a); horizon → 5.3.

**Headline statements.** The three statements of the Summary are each made in the layers with the same hypotheses: Kerr–Newman–(anti-)de Sitter (3.1, 3.2), the Hawking and renormalised mass (2.2, 3.5), completeness of null infinity for Schwarzschild and for Minkowski space minus `J⁺(0)` (Checks of 5.2). A design carries no Lean file, so the padding probe and the statability check do not apply at this stage.

**Adversarial table** (values computed by me; "ok" rows show both sides).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 trace form | general n | `tr T = −((n−1)/2)|dφ|² − (n+1)V`, `tr G = −((n−1)/2)R`; `Ric = κ dφ⊗dφ + κV(−1 + (n+1)/(n−1))g = κ(dφ⊗dφ + 2V/(n−1) g)` | ok | none |
| 1.1 divergence, scaling, constants | `c = √2`; `V = s²`, `φ₀ = 1` | `∇^μT_μν = (∇²φ − V′)∂_νφ`; `T_{V_c}(cφ) = c²T_V(φ)`, `V_c′(cφ) = cV′(φ)`; `V′(1) = 2 ≠ 0` | ok | none |
| 1.1, 1.2 induced sources | κ = 1 | scalar `T(ν,ν) = π² + ½(−π² + |dΨ|²) + V`; Maxwell `T₀₀ = |E|² + ¼(−2|E|² + 2|B|²)`, `T₀ᵢ = ε_ijk E_j B_k`; with `G = κT − Λg`: `Φ = (2κμ + 2Λ, κJ)` | ok, agrees with EinsteinConstraintEquations §1.1, §11.1, §11.3 | none |
| 1.2 trace form, N = 4 and N = 3 | `ℝ^{1,2}`, `F = dt∧dx` | `R = κ|dφ|² + 4κV + 4Λ`; `F² = −2`, trace `¼·(−2) = −½` | ok | none |
| 1.2 spherical field | orientation `du∧dv∧vol` | `g⁻¹(du∧dv, du∧dv) = −4/Ω⁴`, `⋆(du∧dv) = −(2r²/Ω²)vol`, `⋆vol = (Ω²/2r²)du∧dv`; `F² = 2(p² − e²)/r⁴`; `T_uv = Ω²e²/(2r⁴) + Ω²(p² − e²)/(4r⁴) = Ω²(e² + p²)/(4r⁴)`; `T_AB = (e² + p²)/(2r²)γ`; Kommemi's `2r²Ω⁻²F_uv = −e` | ok | none |
| Conventions: Hodge star witness | `−D dt² + D⁻¹dr² + r²γ` | `g^{tt}g^{rr} = −1`, `⋆(dt∧dr) = −r² vol`, charge of `−(e/r²)dt∧dr` is `e`; equals the double-null field with `Ω² = D`, `du∧dv = (2/D)dt∧dr` | ok | none |
| 2.1 Checks | Minkowski, Schwarzschild, de Sitter patch, `ℝP²` orbits | `m = 0`; `m = M`; `m = r³/2`, `ϖ_Λ = r³/2 − 3r³/6 = 0`; `r = |x|/√2`, `m = r/4` | ok | none |
| 2.2 gauge and mass | `(f(u), h(v))` | `Ω̃² = Ω²/(f′h′)`, `Ω̃⁻²∂_ũr∂_ṽr = Ω⁻²∂_ur∂_vr` | ok | N04 |
| 2.2 (R1)–(R5) | Schwarzschild, de Sitter, RN, RN–de Sitter | `Ric_AB`: `1 − rD′ − D = 0` for `D = 1 − 2M/r`; `Ric_uv = (D/4)(D″ + 2D′/r)` is `0` for Schwarzschild and `−3D/2 = Λg_uv` for `D = 1 − r²`; (R3) for RN–dS: both sides `(D/4r)(2e²/r² − 2M/r + 2Λr²/3)`; (R4) from `Ric_uv` and (R3): `−κ∂_uφ∂_vφ − κΩ²(e² + p²)/(2r⁴) + Ω²m/r³`; (R5) from `∇²φ = −(4/(rΩ²))(∂_u∂_v(rφ) − φ∂_u∂_vr)` | ok | none |
| 2.2 mass equations | general | `∂_vm = −κr²Ω⁻²∂_ur(∂_vφ)² + ∂_vr(κ(e² + p²)/(4r²) + (Λ + κV)r²/2)`, so `∂_vϖ_Λ = −κr²Ω⁻²∂_ur(∂_vφ)² + (κ/2)Vr²∂_vr` | ok; agrees with Daf05 (4) at κ = 8π | none |
| 2.2 Raychaudhuri Check | `L = Ω⁻²∂_v` | `L(θ) + θ²/2 = (2/r)Ω⁻²∂_v(Ω⁻²∂_vr) = −κΩ⁻⁴(∂_vφ)²` | ok, LorentzianGeometry §8.2 with n = 3 | none |
| 3.1 Lorentzian, determinant, axis | general; `1/ρ²` variant | `α∧β = −ρ² dt∧dφ`, `det = −ρ⁴sin²θ/Ξ⁴`; axis limit `((r² + a²)/Ξ)(dθ² + θ²dφ²)`; variant gives `Ξ²θ²dφ²`, cone angle `2πΞ` | ok | none |
| 3.1 charge and time orientation | general | `∫₋₁¹ (r² − a²x²)(r² + a²)/(r² + a²x²)² dx = 2`, charge `e`; `α(V) = ρ²`, `β(V) = 0`, `g(V,V) = −Δ_rρ²/Ξ²` | ok; matches Hin18 (3.19) and its charge integral | C09 |
| 3.1 Checks | `a = e = Λ = 0`; `M = a = e = 0, Λ = 3`; `Λ = −3, a = ½, e = 1` | Schwarzschild; `Δ_r = r²(1 − r²)`; `Ξ = ¾`, `Ξ²e² = 9/16` | ok | C06 |
| 3.2 Kerr-star | general; extremal RN; de Sitter | `α = α_* − (Ξρ²/Δ_r)dr`, `β = β_*`, `dr²` cancels; `g_*(X,X) = −(ρ²/Ξ²)(2Δ_r² + Δ_r + 2) < 0`; `g_*(X, −∂_r) = −ρ²/Ξ`; `A − A_* = (Ξer/Δ_r)dr`; `Δ_r = (r − 1)²` | ok; equals CK26 (2.10) since `Δ − a²sin²θ = ρ² − 2mr` | none |
| 3.3 Kerr–Schild pull-back | four sign pairs, numerically at `r = 1.3, a = 0.7, θ = 1.1` | `(r + ia, +a)`: `dr − a sin²θ dφ`; `(r − ia, −a)`: `dr + a sin²θ dφ`; mixed pairs: `dr` coefficient `0.643 ≠ 1` | ok; the mixed pair is Visser's (32) with (34) | none (see Source issues) |
| 3.4 tortoise | Schwarzschild, RN, extremal, negative mass, de Sitter | derivatives `r/(r − 2M)`, partial fractions `A + B = r₊ + r₋`, `r²/(r − M)²`, `r/(r + 2|M|)`; `artanh r → +∞` | ok except the asymptotics sentence | C07 |
| 3.5 | RN–dS; modes; `Λ = 1/10, 1/9` | `m = M − e²/2r + Λr³/6`, `ϖ_Λ = M`; `ψ″ = (DD′/r − ω² + D(ℓ(ℓ+1)/r² + m₀²))ψ`; `2.56³ − 30·2.56 + 60 ≈ −0.02`, `3.73³ − 111.9 + 60 ≈ 0.0`; `(r − 3)²(r + 6) = r³ − 27r + 54` | ok; potential equals SRVdM26 (1.4) | C04 |
| 4.1 Checks | de Sitter slice; RN slice | `Scal(S³) = 6 = 2Λ`; `Scal = 4m′/r² = 2e²/r⁴ = κ|E|²` | ok at κ = 2 | N03 |
| 4.1 restriction | `U ⊊ Σ` open, complete | impossible | vacuous | C02 |
| 4.2 rigidity, uniqueness | Minkowski, slab, half-space, punctured | two maximal developments: `Ψ∘Φ = id` by rigidity; time translation moves `ι(Σ)` | ok | none |
| 4.3 constraints | spherical reduction; violated data | `(2/(Ω²r))(∂²r − 2∂logΩ ∂r) = −κΩ⁻²(∂φ)²`; `∂_v²r = 2 ≠ 0` | ok; equals Luk12's equation for `∇₄trχ` | none |
| 4.3 reconstruction | Minkowski, `Q = R` closed | faces `{u = u₁}`, `{v = v₁}` not in `{u = 0} ∪ {u̲ = 0}` | fails | R03 |
| 5.1 conformal law | N general; N = 2; N = 4 Checks | `−2(N−1) − (N−2)(N−1) = −N(N−1)`; N = 2 de Sitter: `2 = R_g` with Λ = 0; `ρ²g`: `g̃^{ρρ} = ρ²`, `R̃ = −2 + 2 = 0`, `6ρ·2ρ − 12ρ² = 0`; de Sitter `−sin²T = −1 = −12/12` | ok for N ≥ 3; fails for N = 2 | R04 |
| 5.2 Schwarzschild, Minkowski | `r₀ = 4M` | `L̲ = 2∂_u − D∂_r`; `Du̇ + ṙ = D(r₀)`, `ṙ = −D(r₀)`; lengths `r₀²/(r₀ − 2M) = 8M`, `r₀ = 4M`; `ℓ = |u₀|/2` | ok | none |
| 5.2 rescaling | `s′ = r + c(ω)` on a Minkowski cone | angular part `−(2/r²)∇c ≠ 0` | fails | R02 |
| 5.3 | open exterior; RN ingoing; `Q = (0,1)²`, `r = 1 + v/(1 − u)` | push-up gives `I⁻ = J⁻`; `dr = g(∂_v + D∂_r, ·)`; `U = ∅` but form (c) is `M` | (c) differs from the sources' region | R01, C01 |
| 5.4 | Penrose factor; spherical wave | `Ω_P = 2/(√(1+u²)√(1+v²)) ∼ r⁻¹(1 + q₀²)^{−1/2}`; `rφ → F(u)`, `ψ(0) = 1` | ok, agrees with WaveEquationsOnLorentzianManifolds §11.3 | none |
| 6.1 | negative mass; Minkowski minus `J⁺(0)` | `r_*(0) = −2|M|log(2|M|)`; globally hyperbolic with Cauchy surface `{t = −1}` (the complement of `J⁺(0)` is a past set), not maximal | ok | none |
| 6.2 | `r = 1 + u(v₀ − v)^{1/2}`; `1 + |u|^α` | `Γ^u_AB = 2r∂_vr γ_AB`, `∫(v₀ − v)⁻¹ = ∞`; `∫|u|^{2α−2}` finite iff `α > ½` | ok | none |

**Supplier citations** (every `*Needs:*` item citing another roadmap, resolved on main).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SemiRiemannianFoundations §2.5 | yes, main | yes | Ric, S, G, G+Λg=0 ⇔ Ric=(2Λ/(d−2))g for d≥3, div G=0, conformal laws |
| 1.1 | LorentzianGeometry §2.1 | yes, main | yes | `LorentzianMetric` carrier |
| 1.1 | LorentzianGeometry §3.1 | yes, main | yes | time orientations, spacetimes |
| 1.1 | LorentzianGeometry §4.1 | yes, main | yes | induced data (k = g(∇ν,·)), constraints |
| 1.1 | WaveEquationsOnLorentzianManifolds §1.3 | yes, main | yes | □_g sign, Hodge star α∧⋆β=g⁻¹(α,β)vol, δ |
| 1.1 | EinsteinConstraintEquations §1.1 | yes, main | yes | Φ, μ=Φ₀/2, J=Φ₁, induced data, Φ=(2Λ,0) |
| 1.1 | EinsteinConstraintEquations §11.1 | yes, main | yes | μ=½(π²+|dΨ|²)+V, J=π dΨ |
| 1.2 | WaveEquationsOnLorentzianManifolds §1.3 | yes, main | yes | □_g sign, Hodge star α∧⋆β=g⁻¹(α,β)vol, δ |
| 1.2 | WaveEquationsOnLorentzianManifolds §10.2 | yes, main | yes | Maxwell tensor, T(ν,ν)=½(|E|²+|B|²), divergence (globally hyperbolic M) |
| 1.2 | WaveEquationsOnLorentzianManifolds §10.4 | not on main (Layer 10 ends at §10.3) | not yet | the plan's supplier addition; 10.4 is the next free id at the end of Layer 10; statement checked below |
| 1.2 | SemiRiemannianFoundations §2.5 | yes, main | yes | Ric, S, G, G+Λg=0 ⇔ Ric=(2Λ/(d−2))g for d≥3, div G=0, conformal laws |
| 1.2 | SemiRiemannianFoundations §2.6 | yes, main | yes | warped products of any signature |
| 1.2 | EinsteinConstraintEquations §11.3 | yes, main | yes | μ=½(|E|²+|B_m|²), J=(E×B_m)^♭, n=3 |
| 2.1 | LorentzianGeometry §2.1 | yes, main | yes | `LorentzianMetric` carrier |
| 2.1 | LorentzianGeometry §2.2 | yes, main | yes | Minkowski, de Sitter, Schwarzschild exterior |
| 2.1 | LorentzianGeometry §3.1 | yes, main | yes | time orientations, spacetimes |
| 2.1 | SemiRiemannianFoundations §2.6 | yes, main | yes | warped products of any signature |
| 2.1 | SemiRiemannianFoundations §3.2 | yes, main | yes | geodesics, maximal flow, uniqueness |
| 2.2 | LorentzianGeometry §4.2 | yes, main | yes | null hypersurfaces, double null foliations with g⁻¹(du,du̲)<0, corners |
| 2.2 | LorentzianGeometry §8.2 | yes, main | yes | null Raychaudhuri θ′ = −θ²/(n−1) − |σ|² − Ric(L,L) |
| 2.2 | SemiRiemannianFoundations §2.6 | yes, main | yes | warped products of any signature |
| 3.1 | LorentzianGeometry §2.1 | yes, main | yes | `LorentzianMetric` carrier |
| 3.1 | LorentzianGeometry §2.2 | yes, main | yes | Minkowski, de Sitter, Schwarzschild exterior |
| 3.1 | LorentzianGeometry §3.1 | yes, main | yes | time orientations, spacetimes |
| 3.1 | SemiRiemannianFoundations §2.5 | yes, main | yes | Ric, S, G, G+Λg=0 ⇔ Ric=(2Λ/(d−2))g for d≥3, div G=0, conformal laws |
| 3.1 | WaveEquationsOnLorentzianManifolds §1.3 | yes, main | yes | □_g sign, Hodge star α∧⋆β=g⁻¹(α,β)vol, δ |
| 3.2 | LorentzianGeometry §3.1 | yes, main | yes | time orientations, spacetimes |
| 3.2 | LorentzianGeometry §4.2 | yes, main | yes | null hypersurfaces, double null foliations with g⁻¹(du,du̲)<0, corners |
| 3.3 | LorentzianGeometry §1.2 | yes, main | yes | time cones, orthochronous isometries |
| 3.3 | LorentzianGeometry §2.2 | yes, main | yes | Minkowski, de Sitter, Schwarzschild exterior |
| 3.4 | LorentzianGeometry §2.2 | yes, main | yes | Minkowski, de Sitter, Schwarzschild exterior |
| 3.5 | WaveEquationsOnLorentzianManifolds §1.3 | yes, main | yes | □_g sign, Hodge star α∧⋆β=g⁻¹(α,β)vol, δ |
| 4.1 | EinsteinConstraintEquations §1.1 | yes, main | yes | Φ, μ=Φ₀/2, J=Φ₁, induced data, Φ=(2Λ,0) |
| 4.1 | EinsteinConstraintEquations §5.1 | yes, main | yes | weighted AE classes, Bartnik convention |
| 4.1 | EinsteinConstraintEquations §11.1 | yes, main | yes | μ=½(π²+|dΨ|²)+V, J=π dΨ |
| 4.1 | EinsteinConstraintEquations §11.3 | yes, main | yes | μ=½(|E|²+|B_m|²), J=(E×B_m)^♭, n=3 |
| 4.1 | LorentzianGeometry §4.1 | yes, main | yes | induced data (k = g(∇ν,·)), constraints |
| 4.1 | PositiveMass §0.1 | yes, main | yes | `AsymptoticallyEuclideanEnd`, `FiniteEndedAE`, decay to order 2 |
| 4.2 | LorentzianGeometry §3.1 | yes, main | yes | time orientations, spacetimes |
| 4.2 | LorentzianGeometry §4.1 | yes, main | yes | induced data (k = g(∇ν,·)), constraints |
| 4.2 | LorentzianGeometry §7.1 | yes, main | yes | ∂I⁺(S) closed achronal Lipschitz, empty edge |
| 4.2 | LorentzianGeometry §7.2 | yes, main | yes | Cauchy surfaces, D± |
| 4.2 | LorentzianGeometry §7.3 | yes, main | yes | `IsGloballyHyperbolic` |
| 4.2 | LorentzianGeometry §7.6 | yes, main | yes | causal curves and D⁺_D(S) in subsets of manifolds with boundary or corners |
| 4.2 | SemiRiemannianFoundations §2.7 | yes, main | yes | `IsExtension`, `IsInextendible` |
| 4.2 | SemiRiemannianFoundations §3.2 | yes, main | yes | geodesics, maximal flow, uniqueness |
| 4.2 | EinsteinConstraintEquations §1.1 | yes, main | yes | Φ, μ=Φ₀/2, J=Φ₁, induced data, Φ=(2Λ,0) |
| 4.3 | LorentzianGeometry §4.2 | yes, main | yes | null hypersurfaces, double null foliations with g⁻¹(du,du̲)<0, corners |
| 4.3 | LorentzianGeometry §4.4 | yes, main | yes | null second fundamental form, expansion, shear |
| 4.3 | LorentzianGeometry §7.6 | yes, main | yes | causal curves and D⁺_D(S) in subsets of manifolds with boundary or corners |
| 5.1 | LorentzianGeometry §3.3 | yes, main | yes | I±, J± |
| 5.1 | LorentzianGeometry §3.4 | yes, main | yes | conformal invariance of cones and J± |
| 5.1 | LorentzianGeometry §5.4 | yes, main | yes | affine parameters under conformal change |
| 5.1 | LorentzianGeometry §7.6 | yes, main | yes | causal curves and D⁺_D(S) in subsets of manifolds with boundary or corners |
| 5.1 | SemiRiemannianFoundations §2.5 | yes, main | yes | Ric, S, G, G+Λg=0 ⇔ Ric=(2Λ/(d−2))g for d≥3, div G=0, conformal laws |
| 5.1 | WaveEquationsOnLorentzianManifolds §11.2 | yes, main | yes | Ω=cos T+cos R, ℐ±={T=±(π−R)} |
| 5.2 | LorentzianGeometry §4.2 | yes, main | yes | null hypersurfaces, double null foliations with g⁻¹(du,du̲)<0, corners |
| 5.2 | LorentzianGeometry §4.3 | yes, main | yes | null generators |
| 5.2 | LorentzianGeometry §5.4 | yes, main | yes | affine parameters under conformal change |
| 5.2 | SemiRiemannianFoundations §3.2 | yes, main | yes | geodesics, maximal flow, uniqueness |
| 5.3 | LorentzianGeometry §3.3 | yes, main | yes | I±, J± |
| 5.3 | LorentzianGeometry §5.2 | yes, main | yes | push-up, ∂I⁺=∂J⁺ |
| 5.3 | LorentzianGeometry §7.1 | yes, main | yes | ∂I⁺(S) closed achronal Lipschitz, empty edge |
| 5.3 | LorentzianGeometry §7.6 | yes, main | yes | causal curves and D⁺_D(S) in subsets of manifolds with boundary or corners |
| 5.4 | WaveEquationsOnLorentzianManifolds §11.1 | yes, main | yes | conformal covariance |
| 5.4 | WaveEquationsOnLorentzianManifolds §11.2 | yes, main | yes | Ω=cos T+cos R, ℐ±={T=±(π−R)} |
| 5.4 | WaveEquationsOnLorentzianManifolds §11.3 | yes, main | yes | radiation field, factor (1+q₀²)^(−(n−1)/4) |
| 6.1 | LorentzianGeometry §3.2 | yes, main | yes | causal curves, inextendibility |
| 6.1 | LorentzianGeometry §3.3 | yes, main | yes | I±, J± |
| 6.1 | LorentzianGeometry §7.6 | yes, main | yes | causal curves and D⁺_D(S) in subsets of manifolds with boundary or corners |
| 6.2 | LorentzianGeometry §1.3 | yes, main | yes | causal type of subspaces |
| 6.2 | LorentzianGeometry §4.2 | yes, main | yes | null hypersurfaces, double null foliations with g⁻¹(du,du̲)<0, corners |
| 6.2 | LorentzianGeometry §7.4 | yes, main | yes | C⁰-inextendibility |
| 6.2 | SemiRiemannianFoundations §2.7 | yes, main | yes | `IsExtension`, `IsInextendible` |
| 6.2 | SemiRiemannianFoundations §3.2 | yes, main | yes | geodesics, maximal flow, uniqueness |

Source independence: 10 passages compared with 9 sources (Hin18 §3.1–§3.2, Hin26 §3, RSR23 Definition 1.1, Sbi16 Definitions 2.1–2.2, Sbi26 Definition 1.1 and §2.1.2, AKU26 §2.1.1 and Definition 2.4, Daf05 §3, Kom13 p. 7, Luk18 p. 2, Luk12 §2.3), none shared beyond formulas and standard terms (longest run five words, "time orientation preserving isometric embedding"); largest share AKU26 and Hin18, 3 of 14 locators each; contents compared with AKU26 (§1 introduction, §2 preliminaries, §3 onwards the proof): independent, the six layers correspond to no run of its sections.

Research link: the README's list of consumers and the texts read: the vocabulary of Angelopoulos–Kehle–Unger (2026), Chen–Klainerman (2026), Hintz (2018, 2026), Hintz–Vasy (2018), Dafermos–Luk (2025), Rodnianski–Shlapentokh-Rothman (2023), An (2025), Luk (2018), Sbierski (2026) and Kommemi (2013) on stability of black holes, horizons, naked and weak null singularities.

## Not verifiable

- Elaboration: not available (this lane does not elaborate), and a design has no Lean file; nothing was elaborated.
- AKU26, Hin26, Sbi26 and SRVdM26 are held as texts recognised by OCR. Statements and numbers were readable; some displayed formulas were not (the sign in AKU26 (2.3), the displayed metric of Hin26 §3, parts of Sbi26 §2.1.2), so those formulas were checked by recomputation and against Hin18, not against the display.
- DR08 §2.5 and §5.1, CCH12 §2.4 with (2.11), DL25 Theorem 4.2 and Remark 4.5, ACR25 Corollary 1.5 and CD03 Appendix F are cited in the plan and the manifest only, not in the README text. I confirmed that each locator exists in its text and did not compare the statements further.
- Ownership against the open pull requests was checked through the search of their heads and the three nearby roadmaps named above; the other open roadmaps listed for this job are on unrelated subjects and were not read.

## Source issues

- **Misprint** in Vis07 at (32)–(34), §4, printed page 10–11: the source says the Kerr–Schild form has the term `+a(y dx − x dy)` while the coordinate change is `x + iy = (r − ia)e^{iφ} sin θ`; it should be `(r + ia)` with that term, or `−a(y dx − x dy)` with `(r − ia)` to match its (3); affects a stated result.

## For the human reviewers

- Scope: the README says the roadmap proves no existence, stability or censorship theorem (Summary); its three headline statements are computations on explicit metrics. Its sources are refereed articles (ids AKU26 to Vis07 in the manifest).
- Not tested: four sources (AKU26, Hin26, Sbi26, SRVdM26) were read through OCR; the wording comparison against them is correspondingly coarse.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "658419784cf3b28a9746844a9376ff074a4cc27f", "job": "REV-DESIGN-EinsteinEvolutionAndBlackHolesDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
