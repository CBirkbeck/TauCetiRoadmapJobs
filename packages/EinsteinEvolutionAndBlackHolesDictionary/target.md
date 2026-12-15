Verdict: design
Name: EinsteinEvolutionAndBlackHolesDictionary
Base: none
Owner: none

## Scope

A dictionary roadmap. It states definitions and the basic facts and examples (Checks) that test
them. It states no theorem of a research paper. It covers the general-relativity layer that
LorentzianGeometry, SemiRiemannianFoundations, EinsteinConstraintEquations and
WaveEquationsOnLorentzianManifolds leave to their consumers:

- the Einstein–scalar field system with a potential, and the Einstein–Maxwell–neutral scalar field system;
- spherically symmetric spacetimes with the area radius and the Hawking mass, and their reduced
  double-null picture;
- the explicit Kerr–Newman–(anti-)de Sitter family in Boyer–Lindquist (Carter) form, its ingoing
  Kerr-star charts, the Kerr–Schild form, the boosted Kerr family, the Reissner–Nordström–(A)dS family
  and tortoise coordinates;
- globally hyperbolic, future and characteristic developments of Einstein–matter data, the maximal
  development by its universal property, and the spherically symmetric reduced domain `Q_max`;
- conformal completions and future null infinity, the affine criterion for the completeness and
  incompleteness of future null infinity, and radiation fields;
- the escape region, the black-hole region, the event horizon and the domain of outer communication;
- naked singularities and weak null singularities.

Out of scope, as the filing says:

- existence and uniqueness of maximal developments (Choquet-Bruhat–Geroch);
- stability of Minkowski space, Kerr and Reissner–Nordström;
- weak and strong cosmic censorship;
- regularity of horizons and the area theorem;
- the identification of "the Kerr spacetime" with the maximal development of two-ended data.

Not defined here because a roadmap on main owns it. These are cited by section:

- the Klein–Gordon operator and its Cauchy problem: WaveEquationsOnLorentzianManifolds §1.3, §7.2
  and Conventions;
- the Maxwell equations and the Maxwell stress: WaveEquationsOnLorentzianManifolds §10.1–§10.2;
- the Penrose compactification of Minkowski space and the Minkowski radiation field:
  WaveEquationsOnLorentzianManifolds §11.2–§11.3;
- double null foliations: LorentzianGeometry §4.2;
- initial data, the constraint map and the Einstein–scalar and Einstein–Maxwell data:
  EinsteinConstraintEquations §1.1, §11.1, §11.3;
- the Schwarzschild exterior and the de Sitter and anti-de Sitter models: LorentzianGeometry §2.2;
- `C^l`-extensions: SemiRiemannianFoundations §2.7 and LorentzianGeometry §7.4.

The filed "Klein–Gordon equation" entry is therefore **not** a section of this roadmap. Its
Checks 1, 2 and 4 already sit in WaveEquationsOnLorentzianManifolds §1.3. Its Check 3 (mode
separation on Reissner–Nordström) moves to §3.5 below.

The filing's claims that spherical symmetry is "planned at LorentzianGeometry after 2.2" and
that the double-null foliation is "planned at LorentzianGeometry after 4.4" are both wrong. On main,
LorentzianGeometry has no spherical-symmetry section, and its double null foliation is §4.2. So
spherical symmetry is stated here, in §2.1, before its first use.

Conventions for the design:

- **Signature.** Signature `(−,+,…,+)` and time orientations as in LorentzianGeometry §3.1.
  Sources in `(+,−,−,−)` (Hintz 2018, Hintz 2026, LocalVariationalFieldTheory) are converted.
- **Wave operator.** WaveEquationsOnLorentzianManifolds writes `□_g = −|det g|^(−1/2)∂(|det g|^(1/2)g^(μν)∂_ν)`.
  This is the negative of the `□_g` of the filing and of the papers, so the filed `(□_g − m²)φ = F`
  is that roadmap's `(□_g + m²)φ = −F`. Record this adapter once, in the Conventions.
- **Couplings.** The Einstein equations are written `Ric − ½Rg + Λg = κT` with an explicit
  coupling. EinsteinConstraintEquations' units are `κ = 1`, An 2025 uses `κ = 1`, and the
  Einstein–Maxwell–scalar papers use `κ = 2`.

## Final targets

Layers in construction order. The filing's own order had forward references (its Layer 2 needed
Layer 6, Layer 4 needed Layers 8–9 and Layer 5 needed Layer 7) and is replaced. Each item is a
numbered section with its own Needs line.

### Layer 1: Einstein–matter systems

**1.1 Einstein–scalar field system.**
- *Setting:* a time-oriented Lorentzian manifold `(M, g)` of dimension `n + 1 ≥ 3`, a real
  function `φ`, a coupling `κ > 0` and a smooth potential `V : ℝ → ℝ`.
- *Equations:* `Ric − ½Rg = κ(dφ⊗dφ − (½|dφ|²_g + V(φ))g)` together with `∇^μ∇_μφ = V′(φ)`.
- *Special cases:* the filed massless system is `V = 0`, and a cosmological constant is a
  constant `V`.
- *Checks:*
  - tracing gives `R = κ(|dφ|² + 2(n+1)V(φ)/(n−1))`; for `V = 0` this is `R = κ|dφ|²`, so the
    metric equation is `Ric = κ dφ⊗dφ`;
  - `(g, φ)` solves the system with coupling `κ` if and only if `(g, cφ)` solves it with coupling
    `κ/c²` and potential `c²V(·/c)`;
  - for constant `φ` and `V ≡ Λ/κ`, it is the vacuum equation with cosmological constant of
    SemiRiemannianFoundations §2.5;
  - for `κ = 1`, the normal–normal component on a spacelike hypersurface is the energy source
    `μ = ½(π² + |dΨ|²) + V(Ψ)` of EinsteinConstraintEquations §11.1, and the normal–tangential
    component is its `J = π dΨ` up to that roadmap's sign convention for `k` (fixed in the design);
  - in spherical symmetry (§2.2) the `vv`-component reads
    `∂_v(Ω⁻²∂_v r) = −(κ/2)rΩ⁻²(∂_vφ)²`.
- *Locators:* An 2025 (1.1) and §2.2; EinsteinConstraintEquations §11.1.
- *Needs:* SemiRiemannianFoundations §2.5; LorentzianGeometry §2.1, §3.1, §4.1; WaveEquationsOnLorentzianManifolds §1.3 (sign adapter).

**1.2 Einstein–Maxwell–neutral scalar field system.**
- *Setting:* a time-oriented `(M, g)` of dimension `n + 1 ≥ 3`, a 2-form `F`, a real function `φ` and `Λ ∈ ℝ`.
- *Equations:* `Ric − ½Rg + Λg = 2(T^EM + T^SF)`, where `T^EM` is the Maxwell stress of
  WaveEquationsOnLorentzianManifolds §10.2 and `T^SF = dφ⊗dφ − ½|dφ|²g`; the source-free Maxwell
  equations of §10.1 (`dF = 0`, `d⋆F = 0`); and the massless wave equation for `φ`. The Maxwell
  equations are local, so the global hyperbolicity assumed in WaveEquationsOnLorentzianManifolds
  Layer 10 is not needed for the definition.
- *Checks, in dimension 4 with `Λ = 0`, as in AKU:*
  - `T^EM` is trace-free, so `R = 2|dφ|²` and the metric equation is `Ric = 2(dφ⊗dφ + T^EM)`;
  - with `F = 0` it is §1.1 with `κ = 2`, `V = 0`;
  - for the spherical field `F = −(Ω²e/(2r²))du∧dv`, one has `⋆F = ±e vol_(S²)` (the sign is
    fixed by the orientation), `dF = d⋆F = 0` for every `Ω, r`, and the Gauss charge
    `(1/4π)∫⋆F` over every symmetry sphere is `±e`;
  - `T^EM(∂_u,∂_u) = T^EM(∂_v,∂_v) = 0`, so the `uu`- and `vv`-components are the two
    Raychaudhuri constraints `∂_u(Ω⁻²∂_u r) = −rΩ⁻²(∂_uφ)²` and the same with `v`;
  - the induced energy and momentum densities are the sums of the scalar sources of
    EinsteinConstraintEquations §11.1 (`V = 0`) and the electromagnetic sources of §11.3, after the rescaling `φ ↦ √2φ`, `F ↦ √2F` to `κ = 1`.
- *Locators:* AKU Definition 2.1, (2.3)–(2.4), (2.9)–(2.12), (2.15)–(2.16).
- *Needs:* §1.1; WaveEquationsOnLorentzianManifolds §1.3 (Hodge star), §10.1, §10.2; EinsteinConstraintEquations §11.3.

### Layer 2: Spherical symmetry

**2.1 Spherically symmetric spacetimes.**
- *Definition:* a time-oriented `(M, g)` of dimension 4 with an isometric `SO(3)` action whose orbits
  are round 2-spheres or fixed points.
- *Associated data:*
  - the quotient `Q = M/SO(3)`, whose part off the centre carries the 2-dimensional Lorentzian metric `g_Q`;
  - the centre `Γ` (fixed points);
  - the area radius `r = √(Area/4π)`, so that on `M ∖ Γ` the metric is the warped product
    `g_Q + r²γ_(S²)` of SemiRiemannianFoundations §2.6;
  - the Hawking mass, defined by `1 − 2m/r = g(∇r, ∇r)`;
  - for a spherical Maxwell field of charge `e`, the renormalised Hawking mass `ϖ = m + e²/(2r)`.
- *Generality:* AKU's "`M = Q × S²` with `g = g_Q + r²γ` and no centre" is a special case, stated as a
  Check, not as the definition.
- *Checks:*
  - Minkowski space with rotations has `Γ = {r = 0}` and `m = 0`;
  - the Schwarzschild exterior of LorentzianGeometry §2.2 has `m ≡ M`;
  - Reissner–Nordström (§3.5) has `m = M − e²/(2r)` and `ϖ ≡ M`;
  - `m` does not depend on the choice of double-null gauge.
- *Locators:* Kommemi 2013 §2.1–§2.2 (Definition 4, Proposition 2.1, (14)); AKU §2.1.1 and (2.2),
  (2.5); Dafermos 2005 §1.1–§1.2.
- *Needs:* LorentzianGeometry §2.1–§2.2, §3.1; SemiRiemannianFoundations §2.6; Tau Ceti
  `sphereRoundMetric`; Mathlib special orthogonal group.

**2.2 Spherical double-null gauge and the reduced equations.**
- *Definition:* double-null coordinates `(u, v)` on `Q` (the `SO(3)`-invariant case of the double
  null foliation of LorentzianGeometry §4.2), with `g = −Ω²du dv + r²γ_(S²)`, `∂_u`, `∂_v` future
  directed, and gauge freedom `(u, v) ↦ (f(u), h(v))` with `f, h` strictly increasing.
- *Reduced equations:* the reduced forms of §1.1 and §1.2 in this gauge — the wave equations
  for `r`, `log Ω²`, `φ` and the two Raychaudhuri constraints.
- *Checks:*
  - `Ω²` transforms by `(f′h′)⁻¹`;
  - `m = (r/2)(1 + 4Ω⁻²∂_u r ∂_v r)`;
  - the `vv`-Raychaudhuri equation is the spherical case of the null Raychaudhuri equation of
    LorentzianGeometry §8.2.
- *Locators:* AKU §2.1.1–§2.1.2, (2.13)–(2.17); An 2025 §2.3 (Hawking-mass formula); Kommemi 2013 (18)–(27).
- *Needs:* §1.1, §1.2, §2.1; LorentzianGeometry §4.2, §8.2.

### Layer 3: Explicit stationary families

**3.1 Kerr–Newman–(A)dS metrics in Boyer–Lindquist form.**
- *Parameters:* `(M, a, Q, Λ) ∈ ℝ⁴` with `Ξ = 1 + Λa²/3 > 0`. The filing's checker caught that
  `Ξ` can vanish (`Λ = −3`, `a = 1`), and Hintz 2026 §3 likewise requires `b = Ξ > 0`.
- *Metric:* Carter's form, with `ρ² = r² + a²cos²θ`, `Δ_r = (r² + a²)(1 − Λr²/3) − 2Mr + Q²` and
  `Δ_θ = 1 + (Λa²/3)cos²θ`, on `{ρ²Δ_r ≠ 0, 0 < θ < π}`, with its electromagnetic potential.
- *Checks:*
  - `Ξ > 0` gives `Δ_θ ≥ min(1, Ξ) > 0` and `det g = −ρ⁴sin²θ/Ξ⁴`, so the metric is Lorentzian
    on the stated set;
  - `a = Q = Λ = 0` is the Schwarzschild exterior of LorentzianGeometry §2.2 on `r > 2M`;
  - `M = Q = Λ = 0` is Minkowski space in oblate spheroidal coordinates
    `x + iy = √(r² + a²) sinθ e^(iφ)`, `z = r cosθ`;
  - `M = a = Q = 0`, `Λ = 3` on `r < 1` is the static patch of LorentzianGeometry §2.2's de Sitter space;
  - `g⁻¹(dr, dr) = Δ_r/ρ²`;
  - the Gauss charge of the field (normalised by `(1/4π)∫⋆F`) — see the catch below.
- *Locators:* Hintz 2026 §3 (metric before (3.1)); Hintz 2018 §3.2 (3.19); Dafermos–Rodnianski
  2008 §5.1; Chen–Klainerman §2.3.1.
- *Needs:* §1.2; LorentzianGeometry §2.1–§2.2; SemiRiemannianFoundations §2.5.

**3.2 Ingoing Kerr-star charts.**
- *Definition:* for a root `r₀` of `Δ_r` with `Δ_r′(r₀) ≠ 0`, set
  `dv = dt + Ξ(r² + a²)Δ_r⁻¹dr` and `dφ_* = dφ + ΞaΔ_r⁻¹dr` (the filed `b` is `Ξ`), allowing smooth
  radial corrections to `v`, `φ_*`. Add polar-regular charts `(sinθ cosφ_*, sinθ sinφ_*)` near the axis.
- *Checks:*
  - the metric becomes
    `−(Δ_r/(Ξ²ρ²))(dv − a sin²θ dφ_*)² + (2/Ξ)(dv − a sin²θ dφ_*)dr + (ρ²/Δ_θ)dθ² + (Δ_θ sin²θ/(Ξ²ρ²))(a dv − (r² + a²)dφ_*)²`,
    with no `dr²` term, so it extends analytically across `r = r₀`, where `{r = r₀}` is null;
  - `−∂_r` is null (the ingoing principal null direction);
  - for `a = Q = Λ = 0` it is `−(1 − 2M/r)dv² + 2dv dr + r²γ`;
  - changing the integration constants translates `v` and `φ_*`;
  - with `Λ = Q = 0` it is Chen–Klainerman's ingoing Eddington–Finkelstein form (2.10).
- *Locators:* Hintz 2026 §3 (Kerr-star coordinates before (3.1)); Hintz 2018 §3.2 (t* and φ*
  corrections after (3.19)); Hintz–Vasy (3.6); Chen–Klainerman §2.3.2, (2.10);
  Dafermos–Rodnianski 2008 §5.1.
- *Needs:* §3.1; LorentzianGeometry §4.2; Mathlib derivatives and primitives.

**3.3 The Kerr family, its Kerr–Schild form and the boosted Kerr family.**
- *Kerr:* the case `Q = Λ = 0` of §3.1 and §3.2. It is subextremal for `|a| < M`, with
  `r± = M ± √(M² − a²)`. The extension across the outer horizon holds for `|a| < M`; across the
  inner horizon it is stated only for `0 < |a| < M` (at `a = 0`, `r₋ = 0` is a curvature
  singularity — the checker's note). The time orientation of the region `r₋ < r < r₊` is fixed by `−∂_r`.
- *Kerr–Schild form:* `g = η + (2Mr³/(r⁴ + a²z²)) ℓ⊗ℓ`, with `ℓ` null for both `η` and `g`.
- *Boosted Kerr family:* the pullbacks of the Kerr–Schild form along proper orthochronous
  Poincaré maps of `ℝ^(1,3)` (linear part an orthochronous isometry as in LorentzianGeometry §1.2).
- *Rotated family for `Λ ≠ 0`:* only rotations act. As in Hintz–Vasy, the Kerr–de Sitter
  parameters are `(M, a)` with `a ∈ ℝ³`, the rotation axis included, so the family is the
  `SO(3)`-pullback of §3.1.
- *Checks:*
  - `a → 0` gives Schwarzschild in ingoing Eddington–Finkelstein form;
  - the Kerr–Schild form is the §3.2 form (`Q = Λ = 0`) after the change `t̄ = v − r`, `x + iy = (r ± ia)e^(iφ_*)sinθ`, `z = r cosθ` (Visser (34); the design fixes the sign of `a` and drops the Check if it fails);
  - a Poincaré pullback of a Kerr–Schild metric is again of Kerr–Schild form;
  - the identity map gives Kerr.
- *Why the boosted family is needed:* ACR §4.2 needs a Kerr exterior for every ADM vector
  `(E, P, L, C)` with `E > |P|`. That is obtained from this family (Chruściel–Delay Appendix F); it
  motivates the family, and it is not a Check here.
- *Locators:* Visser 2007 §4, (32)–(44); Chruściel–Delay 2003 Appendix F, (F.1)–(F.6);
  Aretakis–Czimek–Rodnianski Corollary 1.5 and §4.2; Dafermos–Luk §2.4; Hintz–Vasy (3.1) and §3.2.
- *Needs:* §3.1, §3.2; LorentzianGeometry §1.2, §2.2.

**3.4 Tortoise coordinates.**
- *Definition:* for `−D dt² + D⁻¹dr² + r²γ` with `D > 0` on an interval `I`, a tortoise
  coordinate `r_*` is a primitive of `1/D` on `I` (unique up to a constant), with `u = t − r_*`,
  `v = t + r_*` and the metric `−D du dv + r²γ`.
- *Checks:* the filed tortoise Checks 1–4 (Schwarzschild `r + 2M log(r − 2M)`; `dr_*/dr = 1/D` by
  partial fractions and the asymptotics; `M = e = 0`; the extremal primitive
  `r + 2M log(r − M) − M²/(r − M)`), plus AKU's convention `v = ½(t + r_*)`, which gives `−4D du dv`.
- *Locators:* AKU §2.2, (2.26); Dafermos–Rodnianski 2008 Appendix F.2.
- *Needs:* LorentzianGeometry §2.2; Mathlib primitives and `Real.log`.

**3.5 Reissner–Nordström–(A)dS family.**
- *Definition:* `D(r) = 1 − 2M/r + e²/r² − Λr²/3` for all real `M, e, Λ`, with the Coulomb field;
  Reissner–Nordström is `Λ = 0`. It is the `a = 0` member of §3.1 (`Ξ = 1`). Negative `M` is
  needed by the naked-singularity Check of §6.1. Define the sub-extremal, extremal and
  super-extremal ranges, the horizon radii `r±`, the exterior `r > r₊`, and the ingoing
  Eddington–Finkelstein form from §3.2.
- *Checks:*
  - the filed Reissner–Nordström Checks 1–4;
  - with its Coulomb field it solves §1.2 with `φ = 0`;
  - `ϖ ≡ M` (§2.1);
  - Klein–Gordon mode separation `r⁻²(r²fR′)′ + (ω²/f − ℓ(ℓ+1)/r² − m²)R = 0` (the filed
    Klein–Gordon Check 3, under the sign adapter);
  - AKU's double-null form `−4D du dv` on the exterior.
- *Locators:* AKU §2.2 and Lemma 2.2; Hintz 2018 §3.1, (3.2)–(3.4); Shlapentokh-Rothman–Van de
  Moortel (1.1), (1.4).
- *Needs:* §1.2, §2.1, §3.1, §3.2, §3.4; WaveEquationsOnLorentzianManifolds §1.3.

### Layer 4: Developments

**4.1 Einstein–matter systems and induced data.**
- *Definition:* an interface that every system here satisfies, so that developments are defined
  once. A system consists of:
  - a solution predicate on `(M, g, fields)`, natural under time-orientation-preserving isometric
    embeddings and local on open sets;
  - an induced-data map on spacelike hypersurfaces into EinsteinConstraintEquations §1.1 data with matter sources.
- *Instances:* vacuum with `Λ`, §1.1 and §1.2. Each instance's induced data are a Check against
  EinsteinConstraintEquations §1.1, §11.1, §11.3.
- *Needs:* §1.1, §1.2; EinsteinConstraintEquations §1.1, §11.1, §11.3; LorentzianGeometry §4.1.

**4.2 Globally hyperbolic developments and the maximal development.**
- *Definitions:*
  - a globally hyperbolic development of data: a solution with a data-preserving embedding of the
    initial manifold as a Cauchy surface;
  - an extension: a time-orientation- and data-preserving isometric embedding;
  - a maximal development: one into which every development extends (the universal property);
  - future developments, with the data surface as past boundary;
  - developments of data on an open subset of the data manifold.
- *Checks:*
  - Minkowski space with `{t = 0}` realises `(δ, 0)`;
  - the slab `|t| < 1` is a development with a proper data-preserving extension;
  - two data-preserving embeddings of a development agree, so a maximal development is unique up to isometry.
- *Locators:* Sbierski 2016 Definitions 2.1–2.2, Theorem 2.8 (statement only), Lemma 3.1,
  Corollary 3.2; Dafermos–Luk Theorem 4.2 and Remark 4.5 (future development of data on a subset).
- *Needs:* §4.1; LorentzianGeometry §3.1, §7.1–§7.3; EinsteinConstraintEquations §1.1.

**4.3 Characteristic data and characteristic developments.**
- *Characteristic data:* data on two transversal null hypersurfaces meeting in a spacelike
  2-sphere (bifurcate), or on a future light cone of a point, in double-null gauge: the induced
  metric on the sphere, `χ`, `χ̲` and the torsion, and the matter data. The null-transport
  (Raychaudhuri) constraints must hold along each hypersurface.
- *Developments:*
  - a characteristic development: a solution with an embedding of the data hypersurfaces as null
    hypersurfaces inducing the data;
  - the maximal characteristic development, by the same universal property as §4.2;
  - in spherical symmetry, the reduced data `(r, Ω², φ, e)` on `C`, the maximal reduced domain
    `Q_max` and the reconstruction `Q_max ×_r S²`.
- *Generality:* a singular vertex is allowed only as a boundary of the development (An 2025's
  Christodoulou data).
- *Checks:*
  - the filed characteristic Checks 1, 2 and 4;
  - the analogy with CompressibleEulerEquationsPartII §3.3's developments of Euler characteristic
    data (same three clauses) — comparison only, no supply;
  - the restriction of the Reissner–Nordström solution to a bifurcate cone is characteristic data, and that solution is a development of it (compare AKU Remark 3.1).
- *Locators:* Luk 2012 §2.3, Definitions 1–2 and (8)–(11); An 2025 §1.1, Theorem 1.1 and §2.3;
  AKU Definition 2.4, Propositions 2.5–2.6; Kommemi 2013 Proposition 2.1.
- *Needs:* §2.2, §4.1, §4.2; LorentzianGeometry §4.2, §4.4, §7.6; CompressibleEulerEquationsPartII §3.3.

### Layer 5: Asymptotic structure

**5.1 Conformal completions and future null infinity.**
- *Definition:* a conformal completion `(M̃, g̃ = Ω²g)` with `M̃` a manifold with boundary
  containing `M` as its interior, `Ω > 0` on `M`, and `Ω = 0`, `dΩ ≠ 0` on the boundary. Future
  null infinity `ℐ⁺` is a designated null boundary component reached by future outgoing null
  geodesics. For `Λ ≠ 0`, asymptotic boundary components of other causal types are allowed.
- *Checks:*
  - replacing `Ω` by `fΩ` with `f > 0` changes neither the boundary nor its causal type;
  - in Minkowski space with `u = t − r`, `ρ = 1/r`, one has `ρ²g = −ρ²du² + 2du dρ + γ`, and
    `ρ = 0` is null;
  - for Schwarzschild, `ρ²g = −(1 − 2Mρ)ρ²du² + 2du dρ + γ`;
  - agreement with WaveEquationsOnLorentzianManifolds §11.2's `ℐ^±` of Minkowski space.
- *Locators:* Dafermos–Rodnianski 2008 §2.5; Dafermos 2005 §3 (`ℐ⁺` in the quotient); Hintz 2026
  Theorem 3.4 and the remark after it (conformal boundary for (A)dS).
- *Needs:* LorentzianGeometry §3.3–§3.4, §5.4, §7.6; WaveEquationsOnLorentzianManifolds §11.2; Mathlib manifolds with boundary.

**5.2 Affine completeness and incompleteness of future null infinity.**
- *Definition:* for an asymptotically flat outgoing null hypersurface with an affine outgoing
  generator `L`, cuts `S_v`, and ingoing null `L̄` with `g(L, L̄) = −2`:
  - `ℐ⁺` is *incomplete* when some `v_i → ∞`, `p_i ∈ S_(v_i)` have maximal ingoing null geodesics
    of uniformly bounded affine length;
  - `ℐ⁺` is *complete* when the infimum of these lengths diverges.
- *Variant:* Christodoulou's completeness measures the length only inside `J⁻(ℐ⁺)`. It is stated
  as a second predicate. Restricted completeness implies completeness, because restricted lengths
  are smaller.
- *Specialisation:* spherical double-null gauge.
- *Checks* (replacing the filed Checks 1–2, which are tautologies):
  - Schwarzschild, with `L = ∂_r` in `(u, r)` and `L̄ = 2∂_u − D∂_r`: the lengths `r₀/D(r₀) → ∞`,
    so `ℐ⁺` is complete although these geodesics end at `r = 0`; inside `J⁻(ℐ⁺)` the length is
    `(r₀ − 2M)/D(r₀) → ∞`;
  - Minkowski space minus `J⁺(0)`: the lengths `|u₀|/2` are bounded, so `ℐ⁺` is incomplete;
  - the filed scaling Check 3;
  - the filed Check 4 (full Minkowski space).
- *Locators:* Rodnianski–Shlapentokh-Rothman Definition 1.1; Dafermos 2005 §5 and §5.4;
  Kommemi 2013 §1 (completeness, p. 7); Dafermos–Rodnianski 2008 §2.5.1; AKU Theorem I part 2.
- *Needs:* §2.2, §5.1; LorentzianGeometry §4.2–§4.3, §5.4; SemiRiemannianFoundations §3.2.

**5.3 Escape region, black-hole region, event horizon, domain of outer communication.**
- *Three escape regions:*
  - (a) `E = J⁻(ℐ⁺) ∩ M`, taken in the completion;
  - (b) `E = J⁻(M_ext)` or `I⁻(M_ext)` for an operational exterior;
  - (c) `E = {p : sup over J⁺(p) of r = ∞}` for a given function `r`.
- *Derived notions:* the black-hole region `M ∖ E`, the future event horizon `∂E` in `M`, and,
  with a past boundary too, the domain of outer communication.
- *Black-hole spacetime:* a separate predicate that also requires §5.2 completeness, because
  Dafermos–Rodnianski define the black-hole region only then.
- *Agreement:* the three forms are not identified without a supplied agreement hypothesis.
- *Checks:*
  - Minkowski space has no black hole;
  - for open `M_ext`, the `I⁻` and `J⁻` forms agree (push-up, LorentzianGeometry §5.2);
  - in spherical symmetry, the quotient form is the projection of the spacetime form;
  - in Reissner–Nordström, `{r > r₊} ⊆ E` and `r = r₊` is null;
  - in the ingoing Schwarzschild chart, `g⁻¹(dr, dr) = 1 − 2M/r < 0` for `r < 2M`, so `r` decreases along future causal curves and such points lie outside the escape region (c); in Minkowski space (a) and (c) both give all of `M`.
- *Locators:* Dafermos–Rodnianski 2008 §2.5.1, §2.5.2, §2.5.4; Kommemi 2013 §1 (p. 8);
  Chruściel–Costa–Heusler §2.4, (2.11); Chen–Klainerman Definitions 3.9–3.10; AKU Theorem I part 2;
  Hintz 2026 Theorem 3.4.
- *Needs:* §5.1, §5.2; LorentzianGeometry §3.3, §5.2, §7.6, §7.7.

**5.4 Radiation fields.**
- *Definition:* for a solution `φ` of the wave equation (or the scalar of §1.1/§1.2) and a
  completion with `ℐ⁺`, the radiation field is the restriction to `ℐ⁺` of `Ω^(−(n−1)/2)φ`, where it
  extends continuously. In spherical symmetry it is `rφ` along outgoing null rays (the Friedlander field).
- *Checks:*
  - agreement with WaveEquationsOnLorentzianManifolds §11.3 on Minkowski space;
  - the filed radiation-field Checks 1–3;
  - the reduced wave equation for `rφ` in spherical double-null gauge (AKU (2.19)).
- *Locators:* AKU (2.19); WaveEquationsOnLorentzianManifolds §11.3.
- *Needs:* §2.2, §5.1; WaveEquationsOnLorentzianManifolds §11.1, §11.3.

### Layer 6: Singular boundaries

**6.1 Naked singularities.**
- *Two notions:*
  - (a) relative to a boundary attachment `M̄ ⊇ M` (`M` open and dense) and a designated singular
    boundary point `p`: `p` is locally naked when some future causal curve in `M` has `p` as its
    past limit, and globally naked when such a curve reaches `ℐ⁺`;
  - (b) a naked-singularity spacetime: the maximal development (§4.2) of complete asymptotically
    flat data whose `ℐ⁺` is incomplete (§5.2).
- *Why both:* (a) is the reading An 2025 uses ("not naked even locally"); (b) is
  Rodnianski–Shlapentokh-Rothman's and Kommemi's definition.
- *Checks:* the filed naked-singularity Checks 1–4. Verified: negative-mass Schwarzschild has
  `r_* = r − 2|m| log(r + 2|m|)`, which is finite at `0`, and `|Riem|² = 48m²/r⁶`.
- *Locators:* Rodnianski–Shlapentokh-Rothman Definition 1.1; Kommemi 2013 §1 (p. 7); An 2025 §1 and §2.3.
- *Needs:* §2.1, §3.5, §4.2, §5.1, §5.2; LorentzianGeometry §3.2–§3.3.

**6.2 Weak null singularities.**
- *Two separate notions:*
  - (a) the extension form: a `C⁰`-extension (SemiRiemannianFoundations §2.7) in which part of
    the boundary of `M` is a smooth null hypersurface `N` (in the sense of LorentzianGeometry §4.2
    for continuous metrics), and no `Γ`-extension gives limit points to **timelike geodesics**
    having limit points on `N`. Here `Γ` is `C^{0,1}_loc` or `C^{1,1}_loc`;
  - (b) the gauge form: `N = {v = v₀}` with the metric continuous up to `N` in a double-null gauge
    and Christoffel symbols not in `L²_loc`.
- *Regularity classes:* SemiRiemannianFoundations §2.7 has only `C^l` classes, so the Lipschitz
  classes `C^{k,1}_loc` are stated here as the general form (one place per notion, wider here).
  Sbierski's theorem (curvature blow-up implies `C^{0,1}_loc`-inextendibility) is excluded.
- *Checks:*
  - the filed Check 1 (`{t < x}` in Minkowski space extends smoothly);
  - the filed Check 2 (`C^{0,1}_loc` implies `C^{1,1}_loc`);
  - the filed Check 3 (`r = 1 + u(v₀ − v)^(1/2)`).
- *Locators:* Sbierski 2026 Definitions 1.1–1.2 and §2.1.2; Luk 2018 §1 (p. 2).
- *Needs:* §2.2, §4.2; SemiRiemannianFoundations §2.7; LorentzianGeometry §4.2, §7.4, §7.7.

## Suppliers

All are on main; none is in an open pull request.

- **LorentzianGeometry:** §1.2, §2.1–§2.2, §3.1–§3.4, §4.1–§4.4, §5.2, §5.4, §7.1–§7.4, §7.6–§7.7,
  §8.2. Pull request #5417 touches its README, but only the header line differs from main.
- **SemiRiemannianFoundations:** §2.5–§2.7, §3.2. #5417 again changes only the header line.
- **EinsteinConstraintEquations:** §1.1, §8.2, §11.1, §11.3.
- **WaveEquationsOnLorentzianManifolds:** Conventions, §1.2–§1.3, §7.2, §10.1–§10.2, §11.1–§11.3.
- **Comparison only, no supply:** LocalVariationalFieldTheory §6.1 (Hilbert stress), and
  CompressibleEulerEquations §8.1–§8.2 with CompressibleEulerEquationsPartII §3.3 (Euler developments).
- **Pinned libraries:**
  - Tau Ceti: `LorentzianMetric`, `TimeOrientation`, `IsFutureCausal`, `IsExtension`/`IsInextendible`,
    `warpedProdTangentSpace`, `minkowskiForm`, `sphereRoundMetric`, `CovariantDerivative.ricciTensor`;
  - Mathlib: special orthogonal groups, `Real.log`, derivatives and primitives.
  - The pins have no causal futures, Cauchy surfaces or global hyperbolicity.

## Consumers

Later general-relativity research roadmaps that state the nine papers' theorems:

- stability of the Reissner–Nordström, Kerr and Kerr–(Newman–)de Sitter families;
- the Aretakis instability;
- regularity of event horizons;
- the Kerr interior and strong cosmic censorship;
- naked singularities and weak cosmic censorship;
- characteristic gluing;
- Klein–Gordon decay on black holes.

LorentzianGeometry's and WaveEquationsOnLorentzianManifolds' consumer lists already point there.
No roadmap on main or in an open pull request consumes these notions yet.

## Sources

All of the following were read under an open licence (arXiv). Exact locators are in `sources.toml`.

- **The filing's nine papers:**
  - Angelopoulos–Kehle–Unger (AKU26);
  - Chen–Klainerman (CK26);
  - Hintz 2026 (Hin26);
  - Shlapentokh-Rothman–Van de Moortel (SRVdM26);
  - An 2025 (An25);
  - Dafermos–Luk (DL25);
  - Sbierski 2026 (Sbi26);
  - Rodnianski–Shlapentokh-Rothman (RSR23);
  - Aretakis–Czimek–Rodnianski (ACR25).
- **Background:**
  - Dafermos–Rodnianski lectures (DR08);
  - Kommemi (Kom13);
  - Dafermos 2005 (Daf05);
  - Sbierski 2016 (Sbi16);
  - Chruściel–Costa–Heusler (CCH12);
  - Luk 2018 (Luk18);
  - Hintz 2018 (Hin18);
  - Hintz–Vasy (HV18);
  - Luk 2012 (Luk12);
  - Chruściel–Delay (CD03);
  - Visser (Vis07).

Choquet-Bruhat–Geroch 1969 and Christodoulou 1999 are cited by the sources, but nothing here
depends on reading them.

## Risks

- **Carriers.** The pins have no causal futures, Cauchy surfaces, global hyperbolicity, manifolds
  with boundary for conformal completions, or `SO(3)` actions on manifolds. So §§4–6 are README
  targets only. `Suggested.lean` can state only explicit-metric algebra:
  - the roots of `D` and `Δ_r`;
  - the tortoise derivative;
  - `det g` and the `dr²` cancellation in Kerr-star charts;
  - flatness at `M = Q = Λ = 0`;
  - the trace identities of §1.1–§1.2.
- **Charge normalisation (catch).** Hintz 2018 (3.19) and Hintz 2026 §3 put `b²Q²` (`b = Ξ`) into
  `Δ_r`, with `Q` the Gauss charge. The filing puts `Q²`. So the filed `Q` is `Ξ` times the
  Gauss charge, and the two agree only when `Λa = 0`. The design must fix the parameter and state
  the Gauss charge as a Check.
- **Weak null singularities (catch).** The filing's "timelike curve" in the extension form must be
  "timelike geodesic", as in Sbierski 2026 §2.1.2. The extension form and the gauge form are
  different notions, and neither may be defined as the conclusion of Sbierski's theorem.
- **Black-hole region.** It depends on the chosen boundary. Dafermos–Rodnianski require a complete
  `ℐ⁺`, and Chen–Klainerman use the `sup r = ∞` form. The design keeps the forms apart (§5.3).
- **Unit and sign clashes:** `κ = 1` versus `κ = 2`; the `□` sign; the signature of Hintz and of
  LocalVariationalFieldTheory; AKU's `v = ½(t + r_*)`.
- **Size.** General characteristic data with matter, and smoothness at the centre in the
  `Q_max ×_r S²` reconstruction, may be large. The design may restrict the general characteristic
  data to double-null gauge, which is what all nine papers use.
- **"The Kerr spacetime".** Dafermos–Rodnianski and Dafermos–Luk sometimes mean the maximal
  development of two-ended data. That identification is a theorem and is out of scope.
