<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36219#issuecomment-7775952065 -->
Red team round 1 pass b (claude) of 3e4d34e

Verdict: needs_changes

**Source independence:** 14 passages compared with 11 sources (the definitions of special Kähler structure, definite and hyperkähler triples, hyperkähler 4-manifold, the ALF, ALG, ALG* and ALH* models, the two asymptotic definitions, the ADHM data, the framed moduli space and circle action, Hitchin's Theorems 2 and 3, the quaternion-Kähler paragraph, Freed's Proposition 1.38), none shared beyond formulas and standard names; largest share SZ24, about 25 of 121 locators; contents compared with SZ24 (introduction, preliminaries, structures over the regular region, two singularity sections, classification): independent, no layer corresponds to a section of it.

**Research link:** Layers 1–5 are the vocabulary of Sun–Zhang (2024, classification and collapsing of gravitational instantons) and Chen–Viaclovsky–Zhang (2024, Torelli theorems for ALG and ALG*); Layer 7 that of Kottke–Rochon (L²-cohomology of the Nakajima metric and monopole moduli) and Kottke–Singer (2015); Layer 6 that of Humbert (2026). Rests on the README's Downstream consumers and on the sources read.

1. **F01** (P2) The hyperkähler quotient theorem of §2.2 is false for a manifold with boundary, and the README never excludes one

   The Conventions (the bullet "Manifolds and metrics", line 124) model every manifold on a model with
   corners, and say only that the statements of §1.1 "are made for manifolds with boundary or corners
   too"; no sentence says that the other layers assume no boundary, or second countability. §2.2 (lines
   393–417) and the second headline of the Summary (line 31) then assert, for any hyperkähler X⁴ⁿ with a
   free proper action on a central level Z, that Z is a submanifold of dimension 4n − 3 dim G and Z/G a
   hyperkähler manifold of dimension 4n − 4 dim G. An implementer who takes the Conventions at their
   word states a false theorem.

   Counterexample. Let X be the closed unit ball of ℍ² with the flat triple, G the circle acting by
   (q₁, q₂) ↦ (q₁e^(it), q₂e^(it)), μ = −½(q₁iq̄₁ + q₂iq̄₂) (the map of the Conventions), ζ = −½i. Since
   |q_a i q̄_a| = |q_a|², |μ| ≤ ½|q|² ≤ ½ with equality only if |q| = 1 and q_a i q̄_a = |q_a|² i, that is
   q_a ∈ ℂ. So Z = μ⁻¹(ζ) = {(q₁, q₂) ∈ ℂ² : |q₁|² + |q₂|² = 1} = S³. The action on Z is free and proper,
   ζ is coadjoint-fixed, and dμ is onto at every point of Z (the tangent spaces at boundary points are
   all of ℍ²); but dim Z = 3, not 4·2 − 3 = 5, and Z/G = S² has dimension 2, not 4, and carries no
   hyperkähler structure. The proof route breaks where it uses the regular-level atlas and the free
   proper quotient theorem: SmoothBundlesConnections B1.4 states its headline for boundaryless, Hausdorff,
   second-countable manifolds, and HamiltonianReduction (Conventions 2, and the generic descent of
   §R3.0, "whose source has no boundary") assumes the same, so the cited sections do not cover the use.

   Smallest repair: in §2.2, "Let (X⁴ⁿ, g, I, J, K) be hyperkähler, without boundary and second
   countable, …" (the hypotheses of the two suppliers), and the same three words in the Summary's second
   headline; or one sentence in the Conventions bullet: "Outside §1.1 manifolds are without boundary and
   second countable." Then the ball is excluded (its interior gives Z = ∅). The example is worth keeping
   as a negative-control Check of §2.2.

2. **F02** (P2) The module docstring of `Suggested.lean` says the pins have no smooth principal circle bundle with a connection 1-form; they have, so the Gibbons–Hawking headline is not shown to be unstatable

   The docstring (lines 38–40) gives as the reason that the Gibbons–Hawking construction (README §3.1,
   the third headline of the Summary) and the smooth extension of §3.2 are not stated: "the pins have
   topological principal bundles (`TauCeti.PrincipalBundle`) but no smooth principal circle bundle with a
   connection 1-form". At the pin, `TauCeti.PrincipalBundle.IsConnectionForm`
   (`TauCeti/Geometry/Manifold/FiberBundle/Principal/Connection.lean`) is exactly a connection form: a
   smooth Lie-algebra-valued 1-form `A : SmoothForm (IB.prod IG) (ManifoldTotalSpace G P) EG 1` on the
   total space of a smooth principal bundle (`[ContMDiffFiberBundle ∞ G P IB IG]`, `[LieGroup IG ∞ G]`)
   that reproduces the fundamental fields and is equivariant; its curvature and structure equation are in
   `TauCeti/Geometry/Manifold/FiberBundle/Principal/Curvature.lean`, and existence in
   `TauCeti.PrincipalBundle.exists_isConnectionForm`. The other carriers of the closedness criterion are
   also at the pin: `TauCeti.SmoothForm.mpullback`, the wedge of smooth forms
   (`TauCeti/Geometry/Manifold/DifferentialForm/Wedge/Smooth/Basic.lean`), `TauCeti.SmoothForm.IsClosed`
   and `TauCeti.SmoothForm.hodgeStar`. So the sentence is false, and the file gives no true reason for
   leaving out a headline of the roadmap.

   Repair: either state the headline on these carriers (for `G = Circle`, a positive smooth `V` on the
   base and a connection form θ: the three forms π*dx_i ∧ θ + π*(V dx_j ∧ dx_k) are closed exactly when
   dθ = π*(∗dV); together with `isHyperkahler_iff_isClosed_kahlerTwoForm` this is the criterion of §3.1),
   or, if a carrier is in fact missing (for instance the metric V g + V⁻¹θ² as a Riemannian structure on
   `ManifoldTotalSpace`, or the identification of the model Lie algebra of the circle with ℝ), name that
   carrier in the docstring instead. I could not elaborate a statement in this pass, so which of the two
   holds is for the repair to decide by elaboration; the present sentence has to go in either case.

3. **F03** (P2) The docstring's reason for not stating the quaternion-Kähler headline, that the pins have no smooth subbundle of End(TM), is false

   Lines 41–43 say: "the pins have no smooth subbundle of the endomorphism bundle `End(TM)`, so a parallel
   rank-3 subbundle locally spanned by complex structures cannot be stated". The pinned Tau Ceti has
   smooth subbundles of an arbitrary smooth vector bundle: a family `V : Π x, Submodule 𝕜' (E x)` with
   `TauCeti.HasLocalContMDiffSubbundleFrames` (`TauCeti/Geometry/Manifold/VectorBundle/Subbundle.lean`;
   `TauCeti.HasLocalContMDiffSubbundleFrames.contMDiffVectorBundle` makes it a smooth vector bundle), and
   this applies to the bundle x ↦ T_xM →L[ℝ] T_xM on which `CovariantDerivative.hom` already acts. So the
   predicate of §6.1 (a family Q of 3-dimensional subspaces with smooth local frames J₁, J₂, J₁J₂ of
   orthogonal complex structures, preserved by the induced connection) can be written at the pins. What
   the headline of Layer 6 lacks is its carrier: the pins have no quaternionic hyperbolic space with its
   invariant metric (no declaration in the pinned Mathlib or Tau Ceti; RealSemisimpleLieGroups'
   `Suggested.lean` records that the pins have no smooth structure on `G ⧸ K`), which is why this package
   adds RealSemisimpleLieGroups §5.8.

   Repair: replace the reason by the true one ("the pins have no quaternionic hyperbolic space
   ℍH^m = Sp(m, 1)/(Sp(m) × Sp(1)) with its invariant metric, the object of RealSemisimpleLieGroups
   §5.8"), and drop the claim about subbundles.

Three findings (all P2), four small corrections, one format note. The mathematics of the 25 sections
and of the supplier addition was recomputed and stands, apart from the missing hypothesis of R01; the
other two findings are false statements about the pinned library in the module docstring of
`Suggested.lean`, one of which decides whether a headline theorem is statable.

## C01 — The docstring's account of what the pins have for quotients is too narrow

Lines 34–37 say that the pins build the quotient of a regular level by a free proper action "only for a
single equivariant moment map". The pin also has the general quotient manifold theorem for a free
proper smooth action, `ProperSMul.orbitRelQuotientChartedSpace` (used in
`TauCeti/Geometry/Lie/Subgroup/Quotient.lean`, and named in the docstring of
`TauCeti.SmoothTwoForm.IsEquivariantMomentMap.orbitRelQuotientChartedSpace` as the theorem it applies). The conclusion
stands for the reason given next in the same sentence: the level of a triple of moment maps is not a
`G`-manifold at the pins (`TauCeti.SmoothTwoForm.IsEquivariantMomentMap.levelSubMulAction` exists for
one moment map only), so its quotient cannot be named without building that first. Say that, and
§2.2 of the README could name `ProperSMul.orbitRelQuotientChartedSpace` beside SmoothBundlesConnections
B1.4.

## C02 — §3.2 asserts completeness of the multi-centre metrics with no route

"Completeness. X is complete and hyperkähler (§3.1, §1.1)" (line 524): §3.1 and §1.1 give the
hyperkähler property, not completeness, and the smooth-extension route above it says nothing about
infinity. One sentence would do: outside a compact set V ≥ a/|x| for some a > 0 (V ≥ c when c > 0), so
a curve leaving every compact set has length at least ∫ V^(1/2) d|x| = ∞, and closed bounded sets are
compact because the circle fibres are compact and the added points close up the ends at the p_j.

## C03 — Hum26 §2.3.2 is cited for a description of Q that it does not give

§6.2 (line 1019) defines Q on the ball "as the span of the right multiplications by i, j, k on
T_xℍ^m = ℍ^m (Hum26 §2.3.2)". Hum26 §2.3.2 only says that a quotient of ℍH^n carries local almost
complex structures J₁, J₂, J₃ = J₁J₂ whose span Q is globally defined; the ball description is this
roadmap's own, and its route (lines 1022–1026) proves that it is invariant. Move the citation to the
sentence that Q is the bundle Hum26 uses, or write "(the bundle Q of Hum26 §2.3.2)".

## C04 — The scaling Check of §0.2 needs c > 0

"g_(cω) = c g_ω" (line 207): for c < 0 the matrix is still c²Q and the metric is |c| g_ω (the triple
−ω has the metric of ω). Write "for c > 0", or |c|.

## N01 — A reader cannot tell from the Conventions which circle carries Chern number −1 in SmoothBundlesConnections' normalisation

The Conventions fix the Chern number as (1/2π)∫_S F and compute −1 for q ↦ ½qiq̄ with the circle
q ↦ qe^(it); SmoothBundlesConnections B6.2 normalises ⟨c₁(Hopf), [ℂP¹]⟩ = +1 for its Hopf bundle with
its own orientation of the base. A half-line saying that the two differ by the orientation of S²
(or that this bundle is the dual of B6.2's Hopf bundle, whichever the implementer finds) would save a
sign hunt. I did not compute the comparison.

## Citations of other roadmaps

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, §1.1, §5.1 | ComplexKahlerGeometry §6.1 | yes (main) | yes | Kähler ⇔ ∇J = 0 for Levi-Civita |
| §1.1 | ComplexKahlerGeometry §1.3 | yes (main) | yes | Nijenhuis tensor and eigenbundles |
| §4.5 | ComplexKahlerGeometry §7.6 | yes (main) | yes | complex tori E/L |
| Conventions, §2.1 | HamiltonianReduction Conventions | yes (main, under SymplecticGeometry) | yes | d⟨μ, ξ⟩ = ι_(ξ_M)ω, ξ_M = d/dt exp(tξ)·x; its circle on ℂ has μ = −½\|z\|², as the left-circle Check of §2.1 |
| §2.1 | HamiltonianReduction §R1.3 | yes | yes | equivariant moment maps, shifts, restriction |
| §2.1, §2.2 | HamiltonianReduction §R3.0 | yes | yes, for boundaryless sources only | differential identity; generic form descent (R01) |
| §2.2 (not used) | HamiltonianReduction §R3.0a | yes | n/a | single moment map, as the README says |
| §2.2 | SmoothBundlesConnections B1.4 | yes (main) | yes, for boundaryless second-countable manifolds only | free proper quotient (R01) |
| §7.3 | SmoothBundlesConnections B2.2 | yes | yes | L² sections |
| Conventions, §3.1, §7.2 | SmoothBundlesConnections B3.1 | yes | yes | principal connections |
| Conventions, §3.1, §5.1, §7.2 | SmoothBundlesConnections B4.1 | yes | yes | curvature, d_∇, F = dA + ½[A ∧ A] |
| §7.2, §7.3 | SmoothBundlesConnections B4.2 | yes | yes | gauge group and its actions |
| §5.1 | SmoothBundlesConnections B5.2 | yes | yes | flat ⇔ local parallel trivialisations |
| Conventions, §3.1, §3.2, §4.4, §4.6, §4.8 | SmoothBundlesConnections B6.2, B6.3 | yes | yes | c₁, classification, F is a curvature iff [F/2π] integral (N01 on the sign) |
| §3.1, §3.2, §4.8 | SmoothBundlesConnections B6.5 | yes | yes | torsor of connections of fixed curvature |
| Conventions | RiemannianGeometry Conventions | yes (main) | yes | R(X, Y)Z and K as in the README |
| §1.1, §6.1 | RiemannianGeometry §1.1 | yes | yes | Bianchi identities, Ricci |
| §2.2, §6.1 | RiemannianGeometry §1.3 | yes | yes | Riemannian submersions; ℍP^d with curvature in [1, 4] |
| §1.1, §4.3, §6.2 | RiemannianGeometry R4 item 7 | yes | yes | quotient by a free properly discontinuous group of isometries, completeness of the quotient |
| §3.1 | DifferentialGeometry 12.3 | yes (main) | yes | Laplacian |
| §4.1 | DifferentialGeometry 12.4 | yes | yes | Riemannian volume |
| §7.2 | DifferentialGeometry Layers 0–2 | yes | yes | forms, d |
| §7.2, §7.3 | YangMillsConnectionsAndCaloricGauge §1.1, §1.3 | yes (main) | yes | closed G ⊆ U(N) with Ad-invariant product; gauge identities; F = dA + ½[A ∧ A] |
| §6.2 | RealSemisimpleLieGroups §0.4 | yes (main) | yes | 𝔰𝔭(p, q), θ(X) = −X* |
| §6.2 | RealSemisimpleLieGroups §5.6 | yes | yes | discrete Λ acts properly discontinuously; free when torsion-free; complete quotient |
| §6.2 | RealSemisimpleLieGroups §5.8 | supplier addition of this package (5.8 is free on main) | yes | ball model, metric, curvature −1 − 3\|v*w\|², Ric = −4(m + 2)g |
| 5.8 | LieGroups Layer 9 | yes (main, `TauCetiRoadmap/RepresentationTheory/LieGroups/README.md`, §9.1 and §9.2; cited under the same name by the supplier's own §5.7) | yes | section 5.8 is the unit this package adds to RealSemisimpleLieGroups; a closed subgroup of `GL_N(ℝ)` stable under transpose-inverse with finitely many components has `K_H = H ∩ O(N)` compact and maximal and `K_H × 𝔭_H → H` a diffeomorphism; under `ℍ^{m+1} ≅ ℝ^{4m+4}` the map `g ↦ (g*)⁻¹` is transpose-inverse and `Sp(m, 1) ∩ O(4m + 4) = Sp(1) × Sp(m)`, so the hypotheses cover the use; connectedness then follows from that of `K̃` |
| §1.1, §1.3 (Checks) | K3Surfaces §2.1, §5.2 | yes (main) | yes | σ = ω_J + iω_K, IJ = K; twistor families |
| §4.5, §5.1 | LengthSpacesAndPointedLimitsDictionary §3.1, §3.5 | yes (open pull request adding the roadmap) | yes | cone metric; flat cone C_β over a circle of length 2πβ |

Dependency check (the command of the brief): `depcheck: 38 roadmaps, 147 edges, 0 problem(s)`. No
UPWARD or CYCLE line.

Ownership: searched main and the open roadmap heads by object (hyperkähler, hyperkähler quotient,
moment map, Gibbons–Hawking, Taub–NUT, Eguchi–Hanson, gravitational instanton, special Kähler,
quaternion-Kähler, quaternionic hyperbolic, ADHM, Nakajima, Bogomolny, monopole, twistor). No other
roadmap defines any of the 25 sections' objects: K3Surfaces has the K3 case only;
YangMillsConnectionsAndCaloricGauge names Bogomolny only as a reference; SeibergWittenTheory's
monopoles are a different equation; HorizonThermodynamicsAndUnruh's "Gibbons–Hawking" is the
boundary term and temperature, not the ansatz. The pinned libraries have no hyperkähler, ADHM or
Ricci-flatness-of-Kähler declaration. No `Suggested.lean` name clashes.

## Suggested.lean: declarations

| declaration | section and context | README | computed / compared | result |
|---|---|---|---|---|
| `IsHyperkahler` (structure) | `Hyperkahler`; E, H, M, I, `IsManifold I ∞ M`; own binders for the Riemannian bundle | §1.1 | fields: three orthogonalities, J₁J₂ = J₃, three `hom` = 0; (I, J, −K) on ℍ fails `apply_apply` (K ≠ −K); dim 0: all fields trivial | agrees |
| `isHyperkahler_iff_isClosed_kahlerTwoForm` | same; no `T2Space` | §1.1, closed triples | (⇒) is the pinned `hom_eq_zero_iff_isClosed_and_nijenhuis_eq_zero`; (⇐) needs N_J₁ = 0 from dω₂ = dω₃ = 0, not in the library; f·(standard) on ℝ⁴: forms not closed, Ric = 3g ≠ 0, both sides false | true as typed; not padding |
| `IsHyperkahler.ricciTensor_eq_zero` | same; `[T2Space M]` (needed by `ricciTensor`) | §1.1 | S²: ρ(e₁, Ie₁) = 1 = −½·(−2); tr(I∘A) = 0 for A commuting with J | true; no pinned Kähler Ricci-form or Ricci-flat statement |
| `ADHMData` (structure) | `ADHM`; index types n, r | §7.1 | four matrix fields of the right shapes | agrees |
| `ADHMData.unitaryAction` | own binders | §7.1 | g⁻¹ = g* on U(n) | agrees |
| `ADHMData.realMoment` | own binders | §7.1 | (2i)⁻¹([B₁, B₁*] + [B₂, B₂*] + ii* − j*j); with ⟨X, Y⟩ = −tr XY it is the ω_I moment map (i-part: both sides −Im tr(i*ξv); j-part: Im tr(ξj*v); B-part: Im tr([ξ, B*]v)) | agrees |
| `ADHMData.eq_one_of_unitaryAction_eq` | own binders | §7.1, freeness | compression to V' = im(g − 1): commutators trace 0, ii* and j*j vanish on V', so 0 = t dim V'; n = ∅: g = 1; t = 0: diagonal commuting pair has torus stabiliser (hypothesis needed) | true; not padding |

The elaborated signatures supplied with the package were compared with the README statements: every
binder a statement needs is in its own signature; nothing changed. I ran no Lean.

Headline theorems of the README: closed triples (stated), Ricci-flatness (stated), hyperkähler quotient
(not statable, C01), ADHM freeness (stated), ADHM quotient hyperkähler of dimension 4nr (not statable,
follows the quotient), Gibbons–Hawking (R02), quaternion-Kähler structure of ℍH^m (not statable, R03
on the reason). No padding found: the three definitions are needed by the stated theorems, there is
no `example`, `#check`, `set_option`, `lemma` or sorry'd data.

## The adversarial pass: values computed

| statement | instances tried | values on each side | result |
|---|---|---|---|
| Conventions: I, J, K and forms | basis 1, i, j, k | I: (i, −1, k, −j); ω_I = e⁰¹ + e²³, ω_J = e⁰² − e¹³, ω_K = e⁰³ + e¹²; right mult.: e⁰¹ − e²³, e⁰² + e¹³, e⁰³ − e¹² | holds |
| σ = ω_J + iω_K of type (2, 0) | σ(Iu, v) | −ω_K + iω_J = iσ | holds |
| μ = −½qiq̄ | dμ_a(v) = Re(iq̄e_a v); q = 1, v = j | dμ = k; (0, 0, 1) | holds |
| Gibbons–Hawking witness at q = 1 | dy = (dx₀, dx₃, −dx₂), θ = dx₁ | dy₁₂₃ ∧ θ = +dx₀₁₂₃; (ω₁, ω₂, ω₃) = (ω_I, ω_J, ω_K) | holds |
| SZ24, CVZ24 orderings | relabelling matrices | cyclic; rows (0,0,1), (0,−1,0), (1,0,0), det +1 | holds |
| §0.1 forms determine structure | (ω_K♭)⁻¹ω_J♭ = K⁻¹J | −KJ = I; likewise J, K | holds |
| §0.2 scaling, GL(3) | Aω | AQAᵀ, volume ×\|det A\|^(2/3), metric ×\|det A\|^(1/3) | holds (C04 for c < 0) |
| §0.2 (ω_I, ω_J, ω_J + ω_K) | Q | det = 1, \|ω_J + ω_K\|² = 4 | holds |
| §1.1 Ricci-form factor | unit S² | Σ⟨R(e₁, Ie₁)e_l, Ie_l⟩ = −2, ρ = 1 | −½ holds |
| §2.1 adjoint action on 𝔤 ⊗ ℍ | all three μ_a against ω_a(ξ_X, v) | four terms each agree; μ₂ + iμ₃ = [α, β] | holds |
| §2.1 left circle | conjugation of L_j | L_(je^(−2it)); ω_I moment map −½\|q\|² | holds |
| §2.2 | ℍ² at ζ = 0 | level {(q, qju)}, residual ±1, slice q ↦ (q, qj) horizontal (⟨v, qi⟩ − ⟨v, qi⟩ = 0), metric 2\|dq\|² | holds |
| §2.2 | closed ball of ℍ², ζ = −½i | dim Z = 3 ≠ 5, dim Q = 2 ≠ 4 | fails: R01 |
| §3.1 closedness | dω_i | −dx_i ∧ F + ∂_iV dx₁₂₃; F = ∗dV | holds |
| §3.1 flat model | V = 1/(2\|x\|) = 1/\|q\|² | horizontal and fibre norms Euclidean; flux −2π | holds |
| §3.2 extension formula | (1 + u)⁻¹ − (1 + u), u = \|q\|²h | −(2u + u²)/(1 + u); P₀ term smooth | holds |
| §3.2 N = 2, c = 0 | φ' = 2φ, x' = x/2 | V' = 4V = 2/(2\|x'\|) | holds |
| §4.2 test metric | k = 0 term | 2(1 + \|x\|²)^(−1/2) ≥ \|x\|⁻¹ for \|x\| ≥ 1 | order 1, not 2 |
| §4.2 composition | complement of image | r(y) ≤ c·r(φ⁻¹y) < cR'; constant c^(δ+k) | holds |
| §4.2 weights | s = rV^(1/2), V ≍ log r | r^(−δ−k)/s^(−δ'−k) → 0; s ≥ r | holds |
| §4.4 D_k | n = \|4 − 2k\|, R_j | curvature of ±nθ₀ is ∗d((k − 2)/\|x\|); (qj)i(qj)‾ = −qiq̄; R_j*θ₀ = −θ₀; j² = −1 ∈ μ_n; R_β ι R_β⁻¹ = R_(2β) ι | holds |
| §4.5 | crystallographic orders; alternative gluing | β ∈ {1/6, 1/4, 1/3, 1/2, 2/3, 3/4, 5/6, 1}; factor e^(4πiβ) | holds |
| §4.6 | σ's, ι, Chern number, comparison with SZ24 | σ₂σ₁ = σ₃^(2ν)σ₁σ₂; ισ₂ι⁻¹ = σ₃^ν σ₂⁻¹; ∗dV = (ν/π)dθ₁ ∧ dθ₂; L² = 1/2π gives κ₀ = −(ν/π) log 2π; volume 2π³ρ²V | holds |
| §4.6 Catch | base map with linear part A, θ ↦ εθ | triple ↦ εA on the first terms, det(A)A on the second: preserved only for A = ±1 with ε = det A | SZ24's map rotates the triple; Catch holds |
| §4.7 | GH with V ≡ 1 | equals the ALH triple for parallel coordinates rotated by a quarter turn | holds |
| §4.8 | flux, growth, scaling | 2πb; (2/3)(2πb/A)^(1/2)z^(3/2); 2π²bρ²; A' = L⁴A | holds |
| §5.1 | F = z³/6; non-special example | K = 1/(2y³); Δ(y + x²) = 2; τ = −1 + i for (x, x + y) | holds |
| §5.2 | P = (0, −1; 1, 0); cone; cylinder | τ = −1/τ̃; rotation by 2πβ; translation P(1, i) with real part the first column | holds |
| §6.1 non-parallel Q' | [X, J], X = ½(L_i + R_i) | L_k on the first factor, 0 on the second | not in Q |
| §6.2 and the addition | m = 1; Killing form; curvature | \|dx\|²/(1 − \|x\|²)²; B = 4(m + 2) Re tr; B([Y_v, Y_w]²) = −8(m + 2)(1 + 3\|v*w\|²); Ric = −4(m + 2) | holds |
| §7.1 | J² ; μ_J, μ_K ; non-empty level ; t < 0 map | −1; both moment maps agree with ω_J, ω_K on the i, j and B parts; diagonal entries all t; level t ↦ −t, μ_ℂ ↦ μ_ℂ* | holds |
| §7.2 charge-one solution | finite differences at x = (0.3, −0.7, 0.5) | max entry of ∗F − ∇Φ: 1e−11; of ∗F + ∇Φ: 0.7 | solves ∗F = ∇Φ, not the anti-equation |
| §7.2 second-order equations, scaling | signs of d* on ℝ³ | +∗d∗ on 2-forms, −∗d∗ on 1-forms; ∗φ_λ*F = λφ_λ*(∗F) | holds |
| §7.3 Catch | e^(πΦ) at infinity | −1; −e^(πΦ) framed, −1 acts trivially | period π/m; Catch holds |

## Verified sound

- Declarations read: 7 (all), with the module docstring; README lines read: all 1462; bold targets
  and sections read: 25 sections, with the Conventions; the supplier addition (51 lines) and
  `additions.json`.
- The supplier addition RealSemisimpleLieGroups §5.8: belongs to Layer 5 after §5.7, id 5.8 is free on
  main and nowhere mentioned there, the layer name in `additions.json` is the supplier's heading, the
  unit has the form of §5.7, no record line, no source line, and its statements follow visibly from
  §0.4, §5.3 and §5.7 (Killing form, 𝔭, bracket, curvature, Ricci, the comparison ½·g_𝔹 with §5.7's
  metric: all recomputed). The supplier's `Suggested.lean` states nothing for Layer 5, so no Lean
  addition is due. Not stated in the supplier, in any other roadmap or in the pinned libraries.
- Locators verified against the texts: about 86 (SZ24 19, CVZ24 9, Hit92 11, CC21 5, Hei12 1,
  HSVZ22 3, Fre99 14, Hum26 3, Car11 2, NY03 2, KR24 5, KS15 12). All support the claims they are
  attached to, with C03 the one imprecise attribution.
- Checks tested: every Check of Layers 0–7 was recomputed except the items under "Not verifiable";
  none is false, and none is vacuous in a way that matters.
- Sibling citations checked: 28 rows above, each opened at main or at the open head.
- Pinned names: all 60 library names of the README resolve at the pins (including
  `TauCeti.SmoothForm.addDescend`, generated additively, and
  `Bundle.ContMDiffRiemannianMetric.isLocalRiemannianIsometry_quotient`);
  `TauCeti.SmoothTwoForm.Compatible.isKahler_iff_leviCivita_hom_eq_zero` and
  `…isInvolutiveComplexDistribution_eigenspace_neg_I_iff` hold with no Hausdorff or boundary
  hypothesis, as §1.1 uses them.
- Policy: no pull-request number, process wording, `lemma`, `set_option`, gap, HTML comment or machine
  path in the README, the Lean file or the addition; the pull request changes only the package folder
  and the report.

## Not verifiable

- That `Suggested.lean` elaborates: no Lean was run in this pass; the supplied elaborated signatures
  were read instead.
- Whether a Gibbons–Hawking statement elaborates on the carriers named in R02.
- |Rm| = O(r⁻³) for Taub–NUT (§4.1), the ALE asymptotics of the multi-centre metrics with c = 0
  (§4.9), and the last Check of §4.9 (no model end of one type is asymptotic to one of another): standard,
  not recomputed. The figure 12.41 of §7.2 was not reproduced; the flux computation gives 4π.
- The five uncertified sources (HKLR87, Sal82, Bes87, Nak99, AH88) and SZ24 Theorem 1.1 were not
  opened; none carries a stated result alone.
- The sign comparison of N01.

## Source issues

- **Error** in SZ24 at Definition 6.12(2), printed page 38: the source says the ℤ₂ action on an I_2k end covers the standard involution of ℝ² and the rotation by π of the circle; it should be the reflection of the circle, with the connection form negated, as in CVZ24 §2.1; affects a stated result.
- **Error** in SZ24 at Remark 3.10, printed page 12: the source says the monodromy of a conjugate pair lies in purely imaginary translations times SL(2, ℝ); it should allow any translation in ℂ², its real part being the translational affine holonomy, as its own (3.5); affects nothing.
- **Error** in KS15 at the text after (2.42), printed page 18: the source says the action of e^(tΦ) is non-trivial for 0 < t < 2π/m and the circle of period 2π/m acts freely; it should be period π/m, since at t = π/m the transformation is −1 times a framed one; affects nothing.
- **Misprint** in Car11 at §2, the real moment map, printed page 4: the source says the last term is y y* for a row vector y, a scalar; it should be y* y, an n × n matrix; affects nothing.
- **Misprint** in Hum26 at §2.3.2, printed page 17: the source says Z is the unit ball of Q; it should be the unit sphere, the elements with J² = −1; affects nothing.

Source independence: 14 passages compared with 11 sources (the definitions of special Kähler structure, definite and hyperkähler triples, hyperkähler 4-manifold, the ALF, ALG, ALG* and ALH* models, the two asymptotic definitions, the ADHM data, the framed moduli space and circle action, Hitchin's Theorems 2 and 3, the quaternion-Kähler paragraph, Freed's Proposition 1.38), none shared beyond formulas and standard names; largest share SZ24, about 25 of 121 locators; contents compared with SZ24 (introduction, preliminaries, structures over the regular region, two singularity sections, classification): independent, no layer corresponds to a section of it.

Research link: Layers 1–5 are the vocabulary of Sun–Zhang (2024, classification and collapsing of gravitational instantons) and Chen–Viaclovsky–Zhang (2024, Torelli theorems for ALG and ALG*); Layer 7 that of Kottke–Rochon (L²-cohomology of the Nakajima metric and monopole moduli) and Kottke–Singer (2015); Layer 6 that of Humbert (2026). Rests on the README's Downstream consumers and on the sources read.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3e4d34e45d8f090b30d1328e4d574fb61148abc9", "job": "RT-HyperkahlerAndQuaternionKahlerGeometryDictionary~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
