Verdict: design
Name: HyperkahlerAndQuaternionKahlerGeometryDictionary
Base: none
Owner: none

## Scope

A dictionary roadmap. It states the definitions that recent work on hyperkähler 4-manifolds,
hyperkähler moduli spaces and quaternion-Kähler geometry uses to state its main theorems. Each
definition is stated in the generality its sources use and comes with the few checks that pin it
down. It proves no theorem of a paper. Some definitions presuppose a theorem (that a quotient is
hyperkähler, that a moduli space is smooth). That theorem is either a short basic fact stated with
the definition (marked below) or cited by locator and not stated.

**Owned here.** No roadmap on main, in an open pull request or on the board states any of the
following (see the report):

- quaternionic linear algebra on a Euclidean `4m`-space; definite triples of 2-forms on an
  oriented 4-dimensional space, with the metric they determine;
- hyperkähler structures on Riemannian `4m`-manifolds, in every dimension. K3Surfaces §2.1 states
  only the K3 case, built from its Ricci-flat metric. This roadmap states the general notion and
  says that §2.1 is a case of it;
- hyperkähler triples on oriented 4-manifolds, the datum used by the 4-dimensional papers;
- the twistor sphere of complex structures `aI + bJ + cK`. K3Surfaces §5.2 states the K3 case and
  builds the twistor family on it. The twistor space and its integrability are not in scope;
- hyperkähler moment maps and the hyperkähler quotient (metric and descended triple), on top of
  HamiltonianReduction §§R1.3, R3.0 and R3.0a;
- the Gibbons–Hawking ansatz over flat 3-manifolds `ℝ³/Λ`, and the Taub–NUT space;
- gravitational instantons, and the notion "asymptotic to a model end of order δ";
- the six families of model ends: ALE, ALF (`A_k`, `D_k`), ALG, ALG* (`I_k`, `I*_k`), ALH and ALH*
  (the Calabi model), with the ALE, ALF, ALG, ALG*, ALH and ALH* manifolds built from them.
  **ALE is added** to the filed list. Sun–Zhang's classification (SZ24, Theorem 1.2) names all six
  families, so a paper that needs the other five also needs ALE;
- special Kähler manifolds, and special and conjugate special coordinates with their period
  matrix `τ`;
- quaternion-Kähler structures (dimension `4m`, `m ≥ 2`, with the self-dual Einstein convention in
  dimension 4), with quaternionic projective space as an example;
- quaternionic hyperbolic space `ℍH^m` and its compact quotients. No roadmap defines `ℍH^m`;
  SpecialFunctionsRankOneSymmetricSpaces treats only real hyperbolic space;
- the ADHM hyperkähler quotient and the Nakajima metric;
- monopole configurations and the Bogomolny equation on `ℝ³`, the framed moduli set `M_k` of
  `SU(2)` monopoles with the `L²` metric on its deformation spaces, and the centred and reduced
  spaces `N_k` and `M⁰_k`.

**Not in scope.** These are cited at most, never stated as targets:

- classifications: Sun–Zhang's Theorem 1.2, Kronheimer's ALE classification, Minerbe's ALF-`A_k`
  classification, and the Chen–Chen ALF-`D_k`, ALG and ALH results;
- existence and uniqueness of instantons with prescribed asymptotics (Tian–Yau, Hein); Torelli
  theorems (CVZ24, Theorems 1.5 and 1.10); improved decay (SZ24, Theorem 6.19);
- twistor spaces: integrability of the twistor space, Hitchin's twistor correspondence (Hit92,
  Theorem 1), and the twistor theory of quaternion-Kähler manifolds;
- the Einstein property of quaternion-Kähler metrics, Swann bundles and quaternion-Kähler
  quotients;
- the hyperkähler metric on the cotangent bundle of a special Kähler manifold (Fre99, §2). It can
  be a Part II;
- Nahm's equations, Hitchin moduli spaces, QALE and QFB metrics and their `L²`-cohomology (the
  main theorems of KR24 and Car11);
- compact irreducible holomorphic symplectic manifolds, and asymptotically conical Calabi–Yau
  metrics in higher dimension. The filed text assigns these to CompactHyperkahlerManifolds and
  NoncompactCalabiYauManifolds, but neither roadmap exists on main, in an open pull request or on
  the board. The design states only that they are not in this roadmap;
- K3 surfaces, which stay in K3Surfaces.

## Final targets

The order is what the targets need, worked backwards. Layer 0 is linear algebra. Layer 1 holds the
hyperkähler objects every later layer uses. Layers 2–4 build quotients, the Gibbons–Hawking
ansatz and the model ends on top of it. Layers 5–7 are three branches that depend only on Layers
0–2. Locators are into the versions read (see Sources). Numbering below is a proposal for the
design.

**Layer 0: quaternionic linear algebra.**

- **0.1 Quaternionic Hermitian structures.** On a Euclidean space of dimension `4m`, a triple
  `I, J, K` of orthogonal complex structures with `IJ = K`, and its Kähler forms. The convention
  `ω_I(u, v) = g(Iu, v)` is pinned once. The stabiliser of `(ω_I, ω_J, ω_K)` in `GL(4m, ℝ)` is
  `Sp(m)`, while that of `(I, J, K)` is `GL(m, ℍ)` (Hit92 §3.1). Checks:
  - `ℍ^m` with left multiplication by `i, j, k`;
  - `(aI + bJ + cK)² = −(a² + b² + c²)`;
  - right multiplication by `i, j, k` gives `IJ = −K`, so the sign convention matters.
- **0.2 Definite triples on an oriented 4-space.** Write `ω_a ∧ ω_b = 2 Q_ab μ` for a volume
  form `μ`. When `Q` is positive definite the triple is *definite*. It then determines a unique
  metric for which every `ω_a` is self-dual and whose volume form is `det(Q)^(1/3) μ`. The triple is
  *hyperkähler* when the normalised matrix `det(Q)^(−1/3) Q` is the identity (SZ24, Definitions
  2.9–2.10 and the sentence between them). For a triple with `ω_a ∧ ω_b = 2δ_ab dvol_g`, CVZ24
  (Definition 1.1 and the remark after (1.1)) notes that `ω₃` may need replacing by `−ω₃`. The
  design pins the orientation so that this sign is fixed. Checks:
  - the standard triple on `ℝ⁴` gives the Euclidean metric;
  - an `SO(3)` rotation of the triple keeps the metric;
  - scaling the triple by `c²` scales the metric by `c²`;
  - changing `μ` leaves the metric unchanged.

**Layer 1: hyperkähler manifolds.**

- **1.1 Hyperkähler structure.** On a Riemannian `4m`-manifold, a triple `I, J, K` of
  Levi-Civita-parallel, `g`-orthogonal complex structures with `IJ = K`. Equivalently, `(g, I)`,
  `(g, J)` and `(g, K)` are Kähler in the sense of ComplexKahlerGeometry §6.1 with `IJ = K` (CVZ24,
  Definition 1.1; Hit92 §2.1).
  - Basic fact stated with it: three 2-forms whose pointwise stabiliser is conjugate to `Sp(m)`
    define a hyperkähler structure exactly when they are closed (Hit92, Theorem 2). It is proved
    from Newlander–Nirenberg (ComplexKahlerGeometry §1.4).
  - Checks: flat `ℍ^m` and its quotients by lattices; products; the K3 structure of K3Surfaces
    §2.1 is a compact case.
- **1.2 Hyperkähler triple on an oriented 4-manifold.** A triple of closed 2-forms that is
  hyperkähler pointwise in the sense of 0.2. It determines the metric and, by 1.1, a hyperkähler
  structure (SZ24 §2.4, Definition 2.10; CVZ24, Definition 1.1). Checks:
  - as in 0.2;
  - a pointwise-hyperkähler triple whose forms are not all closed still determines a metric with
    self-dual `ω_a`, but that metric need not be hyperkähler.
- **1.3 Twistor sphere.** The complex structures `I_u = aI + bJ + cK`, `u = (a, b, c) ∈ S²`, are
  parallel and orthogonal, and Kähler with form `aω_I + bω_J + cω_K` (Hit92 §2.1). Checks:
  - the antipodal point gives `−I_u`;
  - K3Surfaces §5.2's sphere is the K3 case.

**Layer 2: hyperkähler moment maps and quotients.**

- **2.1 Hyperkähler moment map.** Let a Lie group act by isometries that preserve the three forms.
  A hyperkähler moment map is a triple `μ = (μ₁, μ₂, μ₃)` of equivariant moment maps in the sense
  of HamiltonianReduction §R1.3, one for each `ω_a` (Hit92 §3.3).
  - Basic fact stated with it: `μ₂ + iμ₃` is `I`-holomorphic (Hit92 §3.6).
  - Checks: right multiplication of the unit circle on `ℍ`, which commutes with `I, J, K`; the
    adjoint action on `𝔤 ⊗ ℍ` (Hit92 §3.9).
- **2.2 Hyperkähler quotient.** Take `ζ ∈ (𝔤*)^G ⊗ ℝ³` a regular value of `μ`, and suppose `G`
  acts freely and properly on `μ⁻¹(ζ)`. Build the quotient manifold as in §R3.0a, with the metric
  that makes the projection a Riemannian submersion (RiemannianGeometry §1.3) and the triple
  descended by §R3.0's generic descent. Its dimension is `dim X − 4 dim G`.
  - Basic fact stated with it: the quotient is hyperkähler (Hit92, Theorem 3, proved from
    Theorem 2; HKLR87 §3).
  - Check: at a point with trivial stabiliser algebra, `dμ` is onto. So the filed hypothesis "`G`
    compact, acting freely on `μ⁻¹(ζ)`" gives a regular value and a proper free action.
  - Check: the circle on `ℍ` gives a point for `ζ ≠ 0`; at `ζ = 0` the action is not free.
  - Check: the circle on `ℍ^n` gives `T*ℂP^(n−1)`, and `n = 2` gives the Eguchi–Hanson space
    (Hit92 §3.8).

**Layer 3: the Gibbons–Hawking ansatz.**

- **3.1 Gibbons–Hawking metric.** The data:
  - `B` open in a flat `ℝ³/Λ`, where `Λ` is a discrete group of translations of rank 0–3, with
    parallel coordinate forms `dx_i`;
  - `V > 0` harmonic on `B`;
  - a principal circle bundle `P → B` with connection `θ` of curvature `∗dV`. This exists exactly
    when `[∗dV/2π]` is integral (SmoothBundlesConnections B6.2, B6.5).

  The metric is `g = V g_B + V⁻¹ θ²`. The triple is `ω_i = dx_i ∧ θ + V dx_j ∧ dx_k` for cyclic
  `(i, j, k)`; SZ24 §3.1.1 and CVZ24 (2.6)–(2.10) list the same triple with the indices relabelled.
  The orientation is pinned once.
  - Basic fact stated with it: the triple is closed, hence hyperkähler, exactly when
    `dθ = ∗dV`.
  - Checks: `V ≡ 1` on the trivial bundle gives `ℝ³ × S¹`. `V = 1/(2|x|)` on the Hopf bundle gives
    flat `ℝ⁴ ∖ 0`, with fibre length `2π/√V`. Multi-centre potentials `c + Σ 1/(2|x − p_j|)`.
    `∗dV` is closed exactly when `V` is harmonic.
- **3.2 Taub–NUT space.** The case `V = λ + 1/(2r)` with `λ > 0` over `ℝ³ ∖ 0`, extended smoothly
  over the nut to a complete metric on `ℝ⁴`. Hit92 §2.4 gives its twistor description. The smooth
  extension is a basic fact stated with it. Checks:
  - `∫_(S²) ∗dV = −2π`, so the circle bundle has Euler number `−1`;
  - the fibre length `2π/√V` tends to `2π/√λ`;
  - `λ = 0` gives the flat metric of 3.1.

**Layer 4: gravitational instantons and their ends.**

- **4.1 Gravitational instanton.** A connected, complete, noncompact hyperkähler 4-manifold with
  `∫ |Rm|² dvol < ∞` (SZ24 §1). Flat examples are allowed, as in SZ24 and the filing. CVZ24, Definition 1.2, adds
  "non-flat"; that is kept as a separate hypothesis. Needs: RiemannianGeometry Layer 1 and
  DifferentialGeometry 12.4. Checks:
  - `ℝ⁴`, `ℝ³ × S¹`, `ℝ² × T²` and Taub–NUT are gravitational instantons;
  - a K3 surface is excluded because it is compact.
- **4.2 Asymptotic to a model end of order δ.** A diffeomorphism `Φ` from a model end
  `E(R) = {r > R}` onto the complement of a compact set, with `|∇^k(Φ*g − g_E)| = O(r^(−δ−k))` for
  every `k` (SZ24 §6.4, the convention before Definition 6.8; CC21, Definition 2.1). These variants
  are recorded as named strengthenings:
  - the same decay for the triple (CVZ24, (1.3) and (1.9));
  - ALG* decay measured in `s = rV^(1/2)` (CVZ24, Definition 1.8);
  - exponential decay for ALH (Hei12, Definition 1.4).
- **4.3 ALE ends.** `(ℝ⁴ ∖ B_R)/Γ` with `Γ ⊂ SU(2)` finite and the flat triple (CC21 §2, model 1).
  Checks:
  - `Γ = 1`;
  - Eguchi–Hanson (the `n = 2` case of 2.2) is ALE with `Γ = {±1}`.

  The filed ALF Check 3 used `ℂ²/{±1}`. That space is not a manifold, so it is an example of
  nothing here; the design replaces it with Eguchi–Hanson.
- **4.4 ALF ends.**
  - `A_k`, `k ∈ ℤ`: Gibbons–Hawking over `ℝ³ ∖ K` with `V = c + (k+1)/(2r)` and `c > 0`.
  - `D_k`, `k ∈ ℤ`: the `ℤ/2` quotient of an `A_(2k−5)` end by an involution covering `x ↦ −x`
    (SZ24, Definition 6.8; CC21 §2, models 2–3).

  Every integer `k` gives a model end. `k ≥ 0` for non-flat instantons is a theorem (SZ24, proof
  of Theorem 6.9 and Remark 6.10, citing Minerbe and Biquard–Minerbe), not part of the definition.
  Checks:
  - `ℝ³ × S¹` is `A_(−1)`;
  - Taub–NUT is `A_0`;
  - the `ℤ/2` quotient of `ℝ³ × S¹` is `D_2` (CC21 §2, model 3);
  - volume growth is cubic.
- **4.5 ALG ends.** Take `β ∈ (0, 1]` and a lattice `Λ ⊂ ℂ` with `e^(2πiβ) Λ = Λ`. The model end
  is CVZ24's Definition 2.3 construction for `|U| > R`: the sector `0 ≤ arg U ≤ 2πβ` in
  `ℂ × ℂ/Λ`, its two edges glued by `(U, V) ~ (e^(2πiβ)U, e^(−2πiβ)V)`, with the flat metric and
  triple. `β = 1` is included, as in SZ24, Definition 6.11, though CVZ24's Table 2.1 omits it.
  Checks:
  - crystallographic restriction: `β ∈ {1/6, 1/4, 1/3, 1/2, 2/3, 3/4, 5/6, 1}`;
  - for `β ∈ {1/4, 3/4}` the lattice is similar to `ℤ[i]`, and for `β ∈ {1/6, 1/3, 2/3, 5/6}` to
    `ℤ[e^(2πi/3)]`; for `β ∈ {1/2, 1}` every lattice occurs (CVZ24, Table 2.1);
  - the gluing preserves the metric and the triple;
  - `{R < |U| < r}` has volume `πβ(r² − R²)·Area(ℂ/Λ)`;
  - `ℂ × T²` is the case `β = 1`;
  - the base is the flat cone `C_β` of LengthSpacesAndPointedLimitsDictionary §3.5 minus a ball
    (SZ24, Example 3.12).
- **4.6 ALG* ends.**
  - `I_k`, `k ≥ 1`: Gibbons–Hawking over `(ℝ² ∖ B_R) × S¹` with a potential `κ₀ + c log r`,
    normalised so that the circle bundle has degree `k` on each torus `{r = r₀}`.
  - `I*_k`: the `ℤ/2` quotient of `I_(2k)` by the free involution covering `−1` on `ℝ²` and a
    reflection of the base circle, and reversing the fibre (CVZ24 §2.1, the involution `ι` after
    (2.10); SZ24, Definition 6.12).

  **Catch.** SZ24, Definition 6.12(2), says the involution covers "the rotation by π on `S¹`". That
  map lifts only with the fibre orientation kept. With base coordinates `(x, y, θ₂)` as in CVZ24 (2.6), it then
  preserves the form `dθ₂ ∧ θ + V dx ∧ dy` but negates the other two forms of the triple, and its monodromy on the torus fibre is unipotent,
  not of type `I*`. The involution that preserves the triple is CVZ24's `ι`, which is also the
  filing's. CVZ24 §2.1 writes out the `I*_ν` model with parameters `κ₀` and `L`: the nilmanifold
  (2.1)–(2.3), the potential and connection (2.4), and `ι` and the scaling after (2.10). That no
  instanton has an `I_k` end is a theorem (SZ24, Remark 6.14). Checks:
  - `ι` preserves the metric and the triple, and acts freely;
  - harmonicity of `V` and integrality of its flux;
  - CVZ24's lower bound on `R` gives `V > 1`;
  - distance grows like `r√(log r)` and volume like `r² log r`, which is quadratic in the
    distance;
  - a constant `V` gives the flat `ℝ² × T²`, which is ALG, not ALG*.
- **4.7 ALH ends.** `T³ × [0, ∞)` with a flat `T³` and the flat triple (SZ24, Definition 6.15).
  CC21 §2, models 5–6, separate the two-ended splitting case `T³ × ℝ` from this one. Checks:
  - volume growth is linear;
  - the flat triple is `dt ∧ dx_i + dx_j ∧ dx_k`.
- **4.8 ALH* ends (Calabi model).** Gibbons–Hawking over `T² × [z₀, ∞)` with `T²` flat of area
  `2π`, `V = bz` and `b ∈ ℤ_(>0)` (SZ24, Definition 6.16). The circle bundle is the degree-`b`
  bundle over `T²`, a Heisenberg nilmanifold (HSVZ22 §2.1), built from SmoothBundlesConnections
  B6.2. Checks:
  - `∗dV` integrates to `2πb` over `T²`;
  - the distance to infinity is of order `z^(3/2)` and the volume of order `z²`, so volume grows
    like `r^(4/3)`;
  - `b > 0` is needed for `V > 0`.
- **4.9 The six asymptotic types.** An ALE, ALF, ALG, ALG*, ALH or ALH* manifold is one
  asymptotic (4.2) to an end of 4.3–4.8. Checks:
  - the volume-growth exponents are 4, 3, 2, 2, 1 and 4/3;
  - Taub–NUT is ALF-`A_0`, Eguchi–Hanson is ALE, and `ℂ × T²` is ALG with `β = 1`.

**Layer 5: special Kähler geometry.**

- **5.1 Special Kähler manifold.** A Kähler manifold with a real flat, torsion-free, symplectic
  connection `∇` such that `d^∇ I = 0` (Fre99, Definition 1.1; SZ24, Definition 3.8). Checks:
  - flat `ℂⁿ` with `∇` the Levi-Civita connection;
  - the cone `C_β` with `τ ≡ i` (SZ24, Example 3.12).
- **5.2 Special and conjugate special coordinates.** Holomorphic coordinates `z^i` are *special*
  when `∇ Re dz^i = 0`. A *conjugate* system `w_j` comes with a flat Darboux frame in which
  `Re z^i = x^i` and `Re w_j = −y_j` (Fre99, Definition 1.37, with this sign). Then
  `τ_ij = ∂w_j/∂z^i` is symmetric with positive-definite imaginary part, and
  `ω = (i/2) Im τ_ij dz^i ∧ dz̄^j` (Fre99, (1.11)–(1.16)). In dimension one, SZ24 (Remark 3.10,
  (3.4)–(3.5)) records the affine monodromy in `√−1ℝ² ⋊ SL(2, ℝ)`. Checks:
  - a constant `τ₀`;
  - in dimension one, `Im τ > 0` is the positivity of `ω`;
  - `τ ↦ τ + A` (`A` real symmetric) under the changes of Fre99, Proposition 1.38(c), and the
    action of `Sp(2n, ℝ)` under (1.39).

**Layer 6: quaternion-Kähler structures.**

- **6.1 Quaternion-Kähler structure.** On a Riemannian `4m`-manifold, `m ≥ 2`, a rank-3 subbundle
  `Q ⊂ End(TM)` that is Levi-Civita-parallel. Locally `Q` is spanned by orthogonal almost complex
  structures `J₁, J₂` and `J₃ = J₁J₂` (Hum26 §2.3.2 for `Q`; Bes87, Chapter 14, and Sal82, §1,
  uncertified). In dimension 4 the term means self-dual Einstein (RiemannianGeometry §1.2 for
  Einstein). Checks:
  - every hyperkähler manifold, with `Q = span(I, J, K)`;
  - `ℍP^m` with the quotient metric of RiemannianGeometry §1.3;
  - in dimension 4 the bundle `Λ⁺` is parallel for every oriented metric, which is why the
    4-dimensional case needs the separate convention.
- **6.2 Quaternionic hyperbolic space and its quotients.** `ℍH^m`, given as `Sp(m,1)/Sp(m)Sp(1)`
  or by a ball model, and its quotients by torsion-free cocompact lattices (RiemannianGeometry R4,
  item 7). These are the spaces of Hum26 §2.3. Checks:
  - `ℍH^m` is quaternion-Kähler (Hum26 §2.3.2);
  - planes `span(v, Jv)` with `J ∈ Q` of norm one have sectional curvature `−4` (Hum26, (2.27),
    citing Bes87 (14.44));
  - with that normalisation, `ℍH¹` is real hyperbolic 4-space of curvature `−4`.

**Layer 7: hyperkähler moduli spaces.**

- **7.1 ADHM quotient and the Nakajima metric.** The data space
  `End(ℂⁿ)² ⊕ Hom(ℂ^r, ℂⁿ) ⊕ Hom(ℂⁿ, ℂ^r)` carries its flat quaternionic structure and the action
  of `U(n)`. Its moment maps are the complex moment map `[B₁, B₂] + ij` and the real moment map;
  the quotient is taken by 2.2 at a nonzero central level of the real moment map, with the complex
  moment map set to 0.
  - Car11 §2 writes the `r = 1` case out in full: the trace-free (centred) data, the quaternionic
    structure, both moment maps, the level set, and the Riemannian submersion. The result is the
    Nakajima metric `g_n` on the centred Hilbert scheme (KR24 §4, (4.1)).
  - NY03 §3.3 gives the algebraic ADHM description `{[B₁, B₂] + ij = 0}//GL_n` for every rank
    `r`. The design states every `r ≥ 1`.
  - Cited, not stated: freeness and regularity at nonzero level, and the identification of the
    quotient with `Hilb^n(ℂ²)` (Nak99, Chapter 2, uncertified). The scheme is the one of
    DAHAQuantumInvariants §3.1, analytified through ComplexComparisonPartII.
  - Checks: equivariance of the moment maps. For `n = 1`, `r = 1` the quotient is flat `ℂ²`.
    Scaling the data by `t` moves the level by `t²` and multiplies the metric by `t²` (Car11 §2.1).
    The centred `n = 2` space is `T*ℂP¹` (KR24 §4).
- **7.2 Monopole configurations and the Bogomolny equation.** A connection `A` on a principal
  `G`-bundle over `ℝ³`, with `G` compact, and a Higgs field `Φ` in the adjoint bundle, satisfying
  `∗F_A = ∇_A Φ` with finite Yang–Mills–Higgs action (KS15, (1.1)–(1.2); Hit92 §7). For `SU(2)`,
  `|Φ| → 1` at infinity, and the charge `k` is the degree of `Φ` on large spheres (KS15, (1.3)).
  Checks:
  - the Bogomolny equation implies the second-order Yang–Mills–Higgs equations;
  - gauge invariance (YangMillsConnectionsAndCaloricGauge §1.3);
  - the explicit charge-one solution.
- **7.3 Framed moduli space of SU(2) monopoles.** `M_k` is the set of solutions of 7.2 with
  charge `k`, divided by the gauge transformations that tend to the identity at infinity. At a
  solution the deformation space is `L²-Ker(L_(A,Φ))`, and the metric is the `L²` inner product on
  it (KS15, (1.4)–(1.7)). The centred space `N_k` (KS15 §2.7) and the reduced space
  `M⁰_k = N_k/S¹` (KR24 §6) are stated with it.
  - Cited, not stated: `M_k` is a smooth complete hyperkähler `4k`-manifold; `M_1` is flat
    `ℝ³ × S¹`; `M_2` is, up to a finite quotient, `ℝ³ × S¹` times the Atiyah–Hitchin manifold
    (AH88, uncertified; KS15 §1 records these).
  - Check: translations, rotations and the residual circle act by isometries of the `L²` inner
    product.

  The filed "dim `M_k` = 4k" is a theorem, not a check. It stays only as bookkeeping, under the
  cited smoothness.

## Suppliers

All are on main unless marked, and every one comes earlier in the merge order than a new roadmap.

- **ComplexKahlerGeometry**:
  - §1.4 Newlander–Nirenberg;
  - §5.1, with Tau Ceti's pointwise star;
  - §6.1 Kähler metrics and `∇J = 0`, via `TauCeti.SmoothTwoForm.IsKahler`;
  - §7.6 complex tori;
  - §8.2 nilmanifold torus bundles, for the nilmanifolds of 4.6 and 4.8.
- **DifferentialGeometry**:
  - Layers 0–2: forms, `d`, orientations;
  - Layer 5: integration;
  - Layer 12: 12.3 Laplace–Beltrami and 12.4 Riemannian volume.
- **RiemannianGeometry**:
  - §1.1 curvature identities;
  - §1.2 local symmetry and the Einstein factor;
  - §1.3 metric changes and Riemannian submersions, with the `ℍP^d` metric;
  - R4 item 7: quotients by free, properly discontinuous isometric actions, and their
    completeness.
- **SmoothBundlesConnections**:
  - B2.2 fibre metrics and `L²` sections;
  - B3.1 principal connections;
  - B4.1 curvature;
  - B4.2 the gauge group;
  - B5.2 holonomy and flat connections;
  - B6.2 the first Chern class and circle bundles;
  - B6.5 fixed curvature and the torsor of connections.
- **SymplecticGeometry/HamiltonianReduction**:
  - §R1.3 moment maps. Open pull request #4352 calls them "momentum maps" and keeps the section id;
  - §R3.0 level data and generic form descent;
  - §R3.0a regular reduction.
- **K3Surfaces** §2.1 and §5.2: the K3 cases, used in Checks only.
- **YangMillsConnectionsAndCaloricGauge** §§1.1 and 1.3, and §3.1: structure groups and gauge
  identities on `ℝ^d`.
- **ComplexTori** Milestone 1: flat tori `ℂ/Λ`.
- **DAHAQuantumInvariants** §3.1 (`Hilb_d(ℂ²)` as a scheme) and **ComplexComparisonPartII**
  (analytification): only for the cited identification in 7.1.
- **LengthSpacesAndPointedLimitsDictionary** §3.1 and §3.5 (the flat cone `C_β`). This is open pull
  request #6314. It is in the merge order, and it names gravitational-instanton roadmaps among its
  future consumers.
- **Mathlib**: `Quaternion`, `InnerProductSpace.HarmonicOnNhd`, `ZLattice`, Riemannian bundles.
- **Tau Ceti** (pinned revision):
  - `SmoothForm`, `TauCeti.SmoothForm.hodgeStar` (the Hodge star of smooth forms on an oriented
    Riemannian manifold) and the self-dual forms of `Geometry/Manifold/Riemannian/SelfDual`;
  - `TauCeti.SmoothTwoForm.IsMomentMap` and `TauCeti.SmoothTwoForm.IsEquivariantMomentMap`;
  - `TauCeti.SmoothForm.descendedForm`;
  - `riemannianVolume`, and the curvature norm `riemannCurvatureNorm`;
  - `CovariantDerivative.iteratedCovariantDerivative` and the induced connections on bundles of
    multilinear maps;
  - `SmoothAlmostComplexStructure`.

The filing lists "pr 3270 NilmanifoldsAndNilsequences". That is an outside pull request and is not
in the merge order, so it cannot supply. The Heisenberg nilmanifold of degree `d` is the degree-`d`
circle bundle over `T²` (B6.2), or the explicit quotient of CVZ24 (2.1)–(2.3) and HSVZ22 §2.1.

## Consumers

- Research roadmaps on gravitational instantons, which need 1.2, 3.1, 4.1–4.9 and 5.1–5.2:
  - classification and compactification (SZ24, Theorem 1.2 and Corollary 1.3);
  - Torelli theorems (CVZ24, Theorems 1.5, 1.7, 1.10 and 1.12).
- Collapsing of hyperkähler metrics on K3 (SZ24, Theorem 1.1; HSVZ22). This needs 4.6 and 4.8, and
  Layer 5 for the special Kähler limits.
- `L²`-cohomology of hyperkähler moduli spaces (KR24, Theorems 4.5 and 6.5). This needs 2.2, 7.1
  and 7.3.
- Entropy rigidity near rank-one locally symmetric metrics (Hum26 §2.3). This needs 6.1–6.2.
- LengthSpacesAndPointedLimitsDictionary names gravitational-instanton roadmaps as future
  consumers of its Layers 1–2. This roadmap consumes its §3 and supplies nothing back.

## Sources

Every text below was read through the sources service unless it is marked uncertified. Locators
are into the version read. The design must check each arXiv version's numbering against the
published version it cites, or cite the arXiv version.

| key | work | read at | licence | used for |
|---|---|---|---|---|
| SZ24 | Sun–Zhang, *Collapsing geometry of hyperkähler 4-manifolds and applications*, Acta Math. 232 (2024) | arXiv 2108.12991v2 | open-repository | §1; Thms 1.1–1.2, Cor 1.3; §2.4, Defs 2.9–2.10; §3.1.1; Def 3.8; Rem 3.10, (3.4)–(3.6); Ex 3.12; §6.4, Defs 6.8, 6.11, 6.12, 6.15, 6.16; Rems 6.10, 6.14 |
| CVZ24 | Chen–Viaclovsky–Zhang, *Torelli-type theorems for gravitational instantons with quadratic volume growth*, Duke 173 (2024) | arXiv 2112.07504v2 | open-repository | Defs 1.1–1.3, 1.8; (1.1)–(1.3), (1.8)–(1.9); §2.1 (2.1)–(2.10); Def 2.3, Table 2.1 |
| KR24 | Kottke–Rochon, *L²-cohomology of quasi-fibered boundary metrics*, Invent. Math. (2024) | arXiv 2103.16655v3 | open-repository | §4, (4.1), Thm 4.5; §6, Thm 6.5 |
| Car11 | Carron, *On the QALE geometry of Nakajima's metric*, J. Inst. Math. Jussieu 10 (2011) | arXiv 0811.3870v1 | open-repository | §2, §2.1 (ADHM hyperkähler quotient, `r = 1`) |
| NY03 | Nakajima–Yoshioka, *Lectures on instanton counting* | arXiv math/0311058v1 | open-repository | §3.3 (algebraic ADHM description, any rank) |
| Hum26 | Humbert, *Katok's entropy conjecture near real and complex hyperbolic metrics*, Duke 175 (2026) | arXiv 2409.11197v3 | open-repository | §2.3, §2.3.2, (2.27) |
| Hit92 | Hitchin, *Hyperkähler manifolds*, Sém. Bourbaki exp. 748, Astérisque 206 (1992) | Numdam | open-repository | Thms 1–3; §§2.1, 2.4, 3.1, 3.3, 3.6, 3.8, 3.9, 7 |
| CC21 | Chen–Chen, *Gravitational instantons with faster than quadratic curvature decay (I)*, Acta Math. 227 (2021) | arXiv 1505.01790v2 | open-repository | §2 models 1–6; Def 2.1 |
| Hei12 | Hein, *Gravitational instantons from rational elliptic surfaces*, JAMS 25 (2012) | arXiv 1003.2646v3 (arXiv title *Complete Calabi–Yau metrics from P²#9P̄²*) | open-repository | Def 1.4 |
| HSVZ22 | Hein–Sun–Viaclovsky–Zhang, *Nilpotent structures and collapsing Ricci-flat metrics on K3 surfaces* | arXiv 1807.09367v1 | open-repository | §2.1 (Heisenberg nilmanifolds), §§2.2–3 (Calabi model) |
| Fre99 | Freed, *Special Kähler manifolds*, CMP 203 (1999) | arXiv hep-th/9712042v2 | open-repository | Def 1.1; (1.11)–(1.16); Def 1.37; Prop 1.38, (1.39); §2 |
| KS15 | Kottke–Singer, *Partial compactification of monopoles and metric asymptotics* | arXiv 1512.02979v1 | open-repository | §1 (1.1)–(1.7); §§2.3–2.5, 2.7 |
| HKLR87 | Hitchin–Karlhede–Lindström–Roček, *Hyperkähler metrics and supersymmetry*, CMP 108 (1987) | not read | uncertified | §3 (quotient); witness Hit92 |
| Sal82 | Salamon, *Quaternionic Kähler manifolds*, Invent. Math. 67 (1982) | not read | uncertified | §1; witness Hum26 §2.3.2 |
| Bes87 | Besse, *Einstein manifolds* (1987) | not read | uncertified | Chapter 14, (14.44) as Hum26 cites it |
| Nak99 | Nakajima, *Lectures on Hilbert schemes of points on surfaces* (1999) | not read | uncertified | Chapter 2, as NY03 §3.3 cites it |
| AH88 | Atiyah–Hitchin, *The geometry and dynamics of magnetic monopoles* (1988) | not read | uncertified | Proposition 3.8, as KS15 cites it |

No text is requested. Every definition above is read in an open source, and the uncertified works
are cited only for theorems this roadmap does not state, or alongside an open witness.

## Risks

- **Carriers for the analysis in the definitions.** The pinned Tau Ceti has a curvature norm
  (`riemannCurvatureNorm`) and iterated covariant derivatives of sections of a bundle with a
  connection. Two things remain for the design:
  - "order δ with all derivatives" needs `Φ*g − g_E` as a section of the bilinear-form bundle,
    with the connection induced by `g_E`;
  - `∫|Rm|²` needs the curvature norm of the given metric with `riemannianVolume`.

  Mathlib's `RiemannianBundle` is pointwise, so continuity and smoothness binders are needed. No
  Einstein, holonomy-group, hyperkähler or quaternion-Kähler predicate exists at the pins. On the
  flat or explicit model ends, the design may state decay through coordinate derivatives in the
  model coordinates, which is equivalent there, and say so.
- **Normalisations disagree between the sources and the filing.**
  - The `I_k` potential appears as `k log r` with an unspecified circle (SZ24, Definition 6.12),
    as `κ₀ + (ν/π) log r` on the nilmanifold (2.1)–(2.3) (CVZ24), and as `κ₀ + (k/L) log r` on a
    circle of length `L` (the filing).
  - The ALG gluing direction (`e^(±2πiβ)`) varies.
  - So does the sign of `ω₃` relative to the orientation (CVZ24's remark after (1.1)).
  - The design fixes one convention and recomputes every flux, integrality and volume check
    against it.
- **Definitions that hide theorems.** The filed Nakajima-metric entry presupposes Nakajima's
  identification with the Hilbert scheme. The filed monopole entry presupposes smoothness,
  dimension `4k` and completeness. The filed quotient entry presupposes the HKLR theorem. The
  design must keep each definition and its cited theorem apart (2.2, 7.1, 7.3). It states as basic
  facts only the short ones: Hit92, Theorems 2–3, the Gibbons–Hawking closedness and the Taub–NUT
  extension.
- **New foundations here.** `ℍH^m` (6.2) has no owner and is a Riemannian symmetric space to
  build. Monopole deformation spaces need `L²` kernels of a first-order operator on `ℝ³`; B2.2
  supplies the Hilbert space but no Fredholm theory. Both are confined to their sections and can be
  README-only, as the filing's rules allow.
- **Sources.** These are uncertified:
  - HKLR87: Project Euclid refused the service;
  - Sal82: GDZ gave only a viewer page;
  - Bes87, Nak99 and AH88: paywalled.

  No definition depends on them alone. The formulas in Hit92's extraction are partly lost; the
  design renders the pages it cites.
- **Scope pressure.** The filing names CompactHyperkahlerManifolds and NoncompactCalabiYauManifolds
  as owners of excluded topics, but neither exists. If one is filed later, it takes those topics and
  cites 1.1–1.3 from here.
