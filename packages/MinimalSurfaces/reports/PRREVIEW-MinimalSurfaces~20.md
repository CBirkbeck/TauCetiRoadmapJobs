# Review of MinimalSurfaces (pull request #6212 at 7da0b3f)
Folder: `TauCetiRoadmap/RiemannianGeometry/MinimalSurfaces/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 358 changed lines since `5fb24ec`. I checked the five new sections (2.7, 6.3a, 6.3b, 6.3c, 6.3d) and the existing lines that now point to them or to the parent's new R5a.4 and R5a.5 (6.3, 6.5, 12.1, the scope, the conventions and the supplier contracts). Every Check and every "Prove" item was recomputed and holds, and every citation of another roadmap or of the pinned libraries states what is used. There are no findings; there are two small corrections (the new sections cite no source, and the description understates this folder's change) and two format notes, one of them on untouched text. One fact is left for the human reviewers.

## C01 — The five new sections cite no source, so a reader cannot tell which notion of the literature each one adopts, or where its "Prove" items are proved

2.7, 6.3a, 6.3b, 6.3c and 6.3d are the only numbered items of the README without a `*Sources:*` line, and the change adds no entry to the references. Each section makes a choice among variants found in the literature. 2.7 defines "regular at infinity" by the expansion of w alone, with no slope bound and no derivative expansion. 6.3a takes "bumpy" over all immersed closed minimal submanifolds, covers included, not over the embedded ones. 6.3b–6.3d state theorems with routes but no reference: the local form `u_z = z^k ψ` at a branch point, the smooth extension of the second-variation density across branch points, and the invariance of the index under the logarithmic cutoff. A reader who wants to match these with the papers the description's census draws on has nothing to go on. Everything stated is true (the table below), so this does not block.

The fix would be a `*Sources:*` line on each section, with the locator of the text it follows. Candidates this review could not open: Schoen's 1983 paper in J. Differential Geom. 18 for 2.7's expansion; White's 1991 paper in Indiana Univ. Math. J. 40 for bumpy metrics; Gulliver, Osserman and Royden (Amer. J. Math. 95, 1973) for the local form of branch points. The choice of source and the locators are the author's.

## C02 — The description understates this folder's change

The description lists one existing-text change for this roadmap, "MinimalSurfaces 6.3 and 6.5 cite R5a.4, and 12.1 cites R5a.5", says "Everything else is new text", and says of R5e that "it is the one item heavier than a basic check". At this head three sections here ask for more than checks. 6.3b asks for a proof of the local form of branch points, through the similarity principle and ∂̄-regularity. 6.3c asks for the smooth extension of the second-variation density and the pointwise second-variation identity. 6.3d asks for the invariance of the index under cutoffs at the branch points. Existing paragraphs also change beyond the three citations, by sentences pointing to the new sections:

- the MS2 and MS6 bullets of the scope;
- the boundaries with the parent and with PseudoholomorphicCurveAnalysis;
- the conventions;
- MS1's lines on S5, S6 and R4.3;
- both supplier lists;
- How to read the build;
- the end of 6.1;
- the Examples and Dependencies of Layers 2 and 6.

The description would be accurate with something like: "MinimalSurfaces 6.3b–6.3d also state theorems with proof routes (the local form of branch points, the second variation across them, the invariance of the index); existing paragraphs of its scope, conventions, supplier contracts and layer summaries gain sentences pointing to the new sections."

## N01 — Some Checks and comparisons in the new sections use sections their `*Needs:*` lines do not list

The Checks of 6.3a and 6.3d use 6.5 (the nullity of `Sⁿ_eq`, the index of the Clifford torus, the stability of `ℝP²`). The Checks of 6.3b use 2.1 and MS8's example. 6.3d's statement compares with MS7 and 7.8. None of these appears in the `*Needs:*` lines. No cycle arises, since 6.5 needs only 6.1 and 6.3. Listing them marked "(Checks only)" would keep the lines complete.

## N02 — Untouched text: the Lean statements of 4.2 and 5.1 do not assume the source surface Hausdorff

`range_eq_plane_of_minimal_of_nonneg` and `exists_sq_mul_hessianCoordNormSq_le_lintegral` (`Suggested.lean` lines 55 and 89) carry `[TopologicalSpace S]` with no `[T2Space S]`, while the README's surfaces are Hausdorff. Both statements stay true. Adding `[T2Space S]` would make the Lean and the README agree. This note is carried from the previous review: the file has not changed since the merge base.

## Previous findings

- The previous report raised no finding and no small correction.
- Its N01 (the Hausdorff binder) is not repaired: `Suggested.lean` is unchanged since `5fb24ec`. It lies in untouched text and is carried as N02.

## Verified sound

| Statement | Instance | Roadmap side | Computed side | Result |
|---|---|---|---|---|
| 2.7 change of centre, `n ≥ 3` | `o ↦ o + o′` | `c_j ↦ c_j + (2−n) a o′_j`, a and b kept | `|x′+o′|^(2−n) = |x′|^(2−n) + (2−n)⟨x′,o′⟩|x′|^(−n) + O(|x′|^(−n))`; the `c_j` term moves by `O(|x′|^(−n))` | holds |
| 2.7 change of centre, `n = 2` | `o ↦ o + o′` | `c_j ↦ c_j + a o′_j` | `log|x′+o′| = log|x′| + ⟨x′,o′⟩|x′|^(−2) + O(|x′|^(−2))` | holds |
| 2.7: w determines a, b, `c_j` | limits along rays | determined | `b = lim w`, `a = lim |x|^(n−2)(w−b)`, `c_j = lim t^(n−1)(w(te_j) − b − a t^(2−n))`; `n = 2` likewise | holds |
| 2.7: sub-ends of a regular end | `E′ ⊂ E` | regular at infinity | the exterior graph over `|y−o| > R′` is connected, misses `f(C′)`, lies in E′; the rest of E′ is compact by properness | holds |
| 2.7 catenoid Check | ρ = 10, 100 | `arccosh ρ = log 2ρ − 1/(4ρ²) + O(ρ⁻⁴)` | differences −0.0025094 and −2.50009·10⁻⁵ against −0.0025 and −2.5·10⁻⁵; so `a = ±1`, `b = ±log 2` | holds |
| 2.7 higher-dimensional catenoid | n = 3 | `h = 1.3110`; `a = −1/(n−2)`, `b = h` | quadrature 1.311029 (`K(1/√2)/√2`); `w′ = r^(1−n) + ½r^(3−3n) + …`, `4 − 3n ≤ −n` for `n ≥ 2` | holds |
| 2.7 radial minimal graph | general n | `r^(n−1) w′ (1+w′²)^(−1/2) = 1` | `1 + w′² = r^(2n−2)/(r^(2n−2) − 1)`; `φ′² = φ^(2n−2) − 1` from `φ″ = (n−1)φ^(2n−3)`, `φ(0) = 1` | holds |
| 2.7 helicoid Check | every plane Π | not regular at infinity | Π not vertical: the axis; Π vertical with normal `(cos t₀, sin t₀, 0)`: the line at height `t₀`; linear growth beats `|a| log|x| + C` | holds |
| 2.7 tilted plane | `{x₃ = x₁}` over `{x₃ = 0}` | no expansion | `w = x₁` grows linearly, faster than `a log|x| + b` | holds |
| 6.3a sphere and torus | `S^(n+1)`; flat `T^(n+1)` | not bumpy | nullity `n+1` (`x₁,…,x_(n+1)`); `J = Δ` on `Tⁿ × {t}`, kernel the constants, nullity 1 | holds |
| 6.3a cover Check | `T³/τ`, `τ(x,y,t) = (x+½, y, −t)` | Σ one-sided with nullity 0; its double cover nullity 1 | τ free, `τ²` is the translation by `(1,0,0)`; τ-odd harmonic functions on `T²` are 0; constants are τ-even | holds |
| 6.3b change of coordinate | `z = z(w)` | factors `z′²` and `|z′|²` | `u_w = z′u_z`; `D_(w̄)u_w = z′·conj(z′)·D_(z̄)u_z`, since z′ is holomorphic | holds |
| 6.3b conformal and harmonic | any smooth u | `⟨u_z,u_z⟩ = 0`, `D_(z̄)u_z = 0` | `4⟨u_z,u_z⟩ = |u_x|² − |u_y|² − 2i⟨u_x,u_y⟩`; `4D_(z̄)u_z = D_xu_x + D_yu_y`, as `D_yu_x = D_xu_y` | holds |
| 6.3b mean curvature | `e₁ = u_x/√λ`, `e₂ = u_y/√λ` | `H = (D_xu_x + D_yu_y)^⊥/(2λ)` | `tr B = (D_xu_x + D_yu_y)^⊥/λ`, `H = tr B/2` (R5a.2); tangential part `½∂_x(|u_x|² − |u_y|²) = 0` | holds |
| 6.3b local form | `u_z = z^k ψ` | `λ = 2|z|^(2k)|ψ|²`; T̄ spanned by Re ψ, Im ψ | `λ = |u_x|² = 2|u_z|²`; Re, Im of `z^kψ` are `r^k`-scaled rotations of Re ψ, Im ψ | holds |
| 6.3b Checks | `(Re z², Im z², 0)`; `(z², z³)` | `u_z = z(1,−i,0)`; `½z(2,−2i,3z,−3iz)` | `∂_z Re z² = z`, `∂_z Im z² = −iz`; derivatives `2z`, `3z²`; `⟨ψ,ψ⟩ = 1 − 1 = 0` | holds |
| 6.3b conformality control | `(x, y, x² − y²)` | 2.1's left side `8(y² − x²)` | `Δw = 0`; `−(4x²·2 + 4y²·(−2)) = 8y² − 8x²` | holds |
| 6.3b helicoid | `ũ(s+it)` | conformal, harmonic, equivariant | `|ũ_s|² = |ũ_t|² = cosh² s`; `ũ_ss + ũ_tt = 0`; `t ↦ t + 2π` adds `(0,0,2π)` | holds |
| 6.3c coordinate formula | V, W normal | last term `(8/λ) Re(c d̄)` | `II_xx = −II_yy`; `(D_zũ_z)^⊥ = ½(II_xx − i II_xy)`; `Σ a_ij b_ij = 2(a_xx b_xx + a_xy b_xy) = 8 Re(c d̄)` | holds |
| 6.3c smooth extension | near a branch point | `4 Re(a b̄)/|ψ|²` | `c = z^k a`, `d = z^k b`, `λ = 2|z|^(2k)|ψ|²`: `8|z|^(2k)Re(a b̄)/(2|z|^(2k)|ψ|²)` | holds |
| 6.3c pointwise second variation | normal velocity V, `H = 0` | `q(V,V) + div(Z^⊤) dμ` | `div_Σ V = 0`; `Σ⟨D_iV,e_j⟩⟨D_jV,e_i⟩ = Σ⟨II_ij,V⟩²`; `div_Σ Z^⊥ = −⟨Z^⊥, tr II⟩ = 0` | holds |
| 6.3c sphere Checks | `S²_eq`; its `z²` cover | −8π; −16π | `q = −2 dμ` (curvature sum 2, `II = 0`, `∇^⊥e₄ = 0`); areas 4π and 8π | holds |
| 6.3c catenoid Check | MS7's ν | `⟨(D_zũ_z)^⊥,ν⟩ = −½`; `2 cosh⁻² v dv dθ` | `ν = (−cos θ, −sin θ, sinh v)/cosh v`; `⟨ũ_vv,ν⟩ = −1`, `⟨ũ_θθ,ν⟩ = 1`; `(8/cosh² v)·¼ = |A|²λ` | holds |
| 6.3d cutoff invariance | admissible V; cutoffs of Surfaces §6.2 | `Q_ρ((χ_ε∘π)V) → Q_ρ(V)` | `|V|²` term `≤ sup|V|²·E(χ_ε) → 0`; cross term by Cauchy–Schwarz; negative definiteness on finite-dimensional E is open | holds |
| 6.3d covers | degree d | Q multiplied by d | the density pulls back on d sheets; u unstable implies `u∘p` unstable, not conversely (`ℝP²` row) | holds |
| 6.3d sphere Checks | degree-two covers in `S² × S¹`, `S³` | stable; `Q = −16π` | `∂_θ` parallel, `II = 0`, `Rm(∂_θ,·,·,∂_θ) = 0` give `∫|∇φ|² ≥ 0`; `−2·8π` | holds |
| 6.3d `ℝP²` cover | `S² → ℝP³` | index 1, `ℝP²` stable | `j(j+1) − 2 < 0` only at `j = 0`; `Q(1) = −2·4π = −8π`; τ-odd spectrum `≥ 0` (6.5) | holds |
| 6.3d Clifford lift | `ℂ → S³` | equivariant index 5; index ∞ | `Q = ∫(φ_θ² + φ_ψ² − 2φ²)`; on `(0,L)²`: `(π/L)²(a² + b²) − 2 < 0` iff `a² + b² < 2L²/π²`, about `L²` modes | holds |
| 6.3 and 6.5 with R5a.4 | `ℝPⁿ ⊂ ℝP^(n+1)` | double cover `Sⁿ_eq` | `p ↦ e_(n+2)` at p identifies `Sⁿ_eq` with `S(ν_f)`, τ antipodal; 6.3's Dirichlet case is a domain in a boundaryless source (MS1) | agrees |
| 12.1 with R5a.5 | compact embedded limit | normal graphs | R5a.5's third item: over a compact embedding, `F_v` is an embedding for `C¹`-small v | agrees |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.7 | RiemannianGeometry §R5a.2 | yes | yes: minimality is `H = 0` | |
| 6.1 | RiemannianGeometry §R5b | yes | yes: the polarized index form Q, stability, and the Dirichlet operator `L_D` with its index statement on `W^(1,2)₀` | the sentence 6.1 adds on 6.3c and 6.3d matches R5b's |
| 6.1 | RiemannianGeometry §R5c | yes | yes: the closed case, smooth eigensections, and the index on `C^∞(M;E)` and on smooth sections vanishing on `∂D` | |
| 6.3 | RiemannianGeometry §R5a.4 | yes, added by this pull request | yes: `S(ν_f)`, τ, ν̃, deck-odd sections | boundaryless source; 6.3's Dirichlet case is a domain in one |
| 6.3b | HopfRinow Layer 1 | yes | yes: covariant derivative along a curve | |
| 6.3b | RiemannianGeometry §R4.3 | yes (item 3 of R4) | yes: universal covering manifold with the pulled-back atlas | |
| 6.3b | RiemannianGeometry §R5a | yes | yes: induced metric, normal bundle, normal connection | |
| 6.3b | RiemannianGeometry §R5a.2 | yes | yes: `H = (tr B)/m` | |
| 6.3b | PseudoholomorphicCurveAnalysis §1.2 | yes | yes: embeddings and products | |
| 6.3b | PseudoholomorphicCurveAnalysis §2.4 | yes | yes: Riemann surfaces as analytic atlases, isothermal charts | |
| 6.3b | PseudoholomorphicCurveAnalysis §3.2 | yes | yes: weak regularity for ∂̄ | |
| 6.3b | PseudoholomorphicCurveAnalysis §3.5 | yes | yes: vector similarity principle, isolated zeros, unique continuation | `J = i`, C complex-linear and smooth |
| 6.3c | RiemannianGeometry §R5b | yes | yes: polarized second variation, acceleration independence | |
| 6.3d | Surfaces §5.1 | yes | yes: conformal invariance of the Dirichlet energy | |
| 6.3d | Surfaces §6.2 | yes | yes: product cutoffs at finitely many points, energy tending to 0 | |
| 6.5 | RiemannianGeometry §R5a.4 | yes | yes | |
| 12.1 | RiemannianGeometry §R5a.5 | yes | yes | |

Downstream use: Poincare3D §9.5's branched minimal sphere, 5 clauses: Riemann sphere → PseudoholomorphicCurveAnalysis §2.4; smooth map with covariant derivatives along coordinate curves → HopfRinow Layer 1; weak conformality and harmonicity → 6.3b; branch points → 6.3b; stability → 6.3d.

- Source locators: the changed text adds none. Schoen 1983 (J. Differential Geom. 18) was sought for 2.7 through the sources service, and there is no legal copy.
- Library declarations opened at the pins: 7. `TauCeti.UniversalCover` (`AlgebraicTopology/UniversalCover/Basic.lean`); `instChartedSpace`, `instIsManifold` and `isLocalDiffeomorph_proj` (`Geometry/Manifold/Instances/UniversalCover.lean`); `deckFundamentalGroupEquiv : deck proj ≃* (FundamentalGroup X x₀)ᵐᵒᵖ` (`AlgebraicTopology/UniversalCover/Deck/FundamentalGroup/UniversalCover.lean`); `TauCeti.Manifold.integral_divergence_eq_zero` (`Geometry/Manifold/Riemannian/DivergenceTheorem/Basic.lean`); Mathlib's `deck` (`Topology/Covering/Deck.lean`).
- Cross-roadmap citations resolved: 17, in the table above. Poincare3D §9.5 and Varifolds cite 6.3b, and the parent's R5b cites 6.3c and 6.3d; all three agree with the sections.
- Record: 11 layers at the merge base and at this head; no heading removed, 5 added; no Lean declaration changed.
- Automatic checks: all pass. The dependency check printed `depcheck: 24 roadmaps, 103 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Nothing changes outside the pull request's own folders.
- Elaboration: `Suggested.lean` gives five `sorry` warnings (lines 55, 89, 116, 138, 158) and nothing else.
- Duplication: bumpy metrics, regularity at infinity, branched minimal immersions, equivariant minimal surfaces and the extended normal bundle were searched on main and at the heads of the 316 open pull requests. The only other hits are Poincare3D's least-area spheres, which now cite 6.3b.

Overlap check: read RiemannianGeometry (main and #5417, and this pull request's R5a.4, R5a.5 and R5d), PositiveMass, Varifolds, GeometricCurrents and RicciFlow (open), and Surfaces (main). Shared objects: the two-sided double cover (owner R5a.4, cited by 6.3 and 6.5), normal graphs (owner R5a.5, cited by 12.1) and branched minimal immersions (owner 6.3b, cited by Poincare3D §9.5 and Varifolds). The parent's new R5d on Jacobi fields of minimal immersions repeats, on closed sources, 6.1's clause that the nullity is the multiplicity of 0; that is for the parent's review.

Source independence: changed passages only. No passage was compared with a source: the five new sections cite none, and the changed lines of existing items change only citations of the parent. Largest share: Chodosh, about 60 of about 170 locators, unchanged because the change adds no locator. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 8–12 reach the Choi–Schoen compactness theorem (1985); 7.4–7.5 give Schoen's curvature estimate (1983) by Lynch's route (2026 preprint); 7.8 is Simon's strict stability (2021, 2023). The new 6.3b supplies Poincare3D §9.5's branched minimal spheres for the Morgan–Tian least-area lemmas. This rests on the README and on Poincare3D at this head.

## Not verifiable

- [Simons] §5, the source of 6.5: no legal copy (Ann. of Math. 88), as in earlier reviews. The change to 6.5 is the parent citation only, which was checked against R5a.4.
- Schoen 1983, J. Differential Geom. 18, the evident origin of 2.7's expansion: the Project Euclid page offers no PDF. 2.7 does not cite it.

## Source issues

- none

## For the human reviewers

- Not tested: 2.7 and 6.3a–6.3d cite no source, so their wording was compared with no text. Schoen 1983 (J. Differential Geom. 18), the evident origin of 2.7's expansion, has no legal copy: the Project Euclid landing page offers no PDF.
