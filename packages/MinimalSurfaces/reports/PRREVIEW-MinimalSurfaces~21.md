# Review of MinimalSurfaces (pull request #6212 at 93fe9e5)
Folder: `TauCetiRoadmap/RiemannianGeometry/MinimalSurfaces/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 358 changed lines since `5fb24ec`. I recomputed every Check and every "Prove" item of the five new sections (2.7, 6.3a, 6.3b, 6.3c, 6.3d) and resolved every citation the changed lines make of the parent, of other roadmaps and of the pinned libraries (6.3, 6.5, 12.1, the scope, the conventions and the supplier contracts). All of it holds and there are no findings. There are two small corrections, both standing from the previous review (the new sections cite no source, now with one readable candidate checked; the description understates this folder's change), and two format notes, one of them on untouched text. One fact is left for the human reviewers.

## C01 — The five new sections cite no source, so a reader cannot tell which notion of the literature each adopts, or where its "Prove" items are proved

2.7, 6.3a, 6.3b, 6.3c and 6.3d are still the only numbered items of the README without a `*Sources:*` line, and the references gain no entry. Each section chooses among variants in the literature: 2.7 asks for the expansion of w alone, with no derivative expansion; 6.3a tests all immersed closed minimal submanifolds, covers included; 6.3b–6.3d state theorems with routes but no reference (the local form `u_z = z^k ψ`, the smooth extension of the second-variation density across branch points, the invariance of the index under cutoffs at the branch points). Everything stated is true (the table in the report), so this does not block.

One candidate was opened for this review and fits 6.3b and 6.3c: Ejiri and Micallef, *Comparison between second variation of area and second variation of energy of a minimal surface* (arXiv:0708.2188v1). Its §2 (p. 5) splits the pulled-back tangent bundle of a possibly branched minimal immersion into a tangent bundle twisted at the branch points and a normal bundle defined across them, which is 6.3b's T̄ and ν̄. Its formula (2.27) (p. 7) gives the second variation of area on sections of that normal bundle as `4∫(|(∇_z s)^⊥|² − |(∇_z s)^⊤|² − ⟨R(s,F_z)F_z̄,s⟩) dx dy`. This agrees with 6.3c's coordinate formula: `(∇_z s)^⊤ = −(2c/λ)F_z̄` has squared norm `2|c|²/λ`, so the middle term is `(8/λ)|c|²`. That paper works on closed surfaces without equivariance, so it covers the case of trivial ρ only. Candidates not opened: Schoen (J. Differential Geom. 18, 1983) for 2.7; White (Indiana Univ. Math. J. 40, 1991) for 6.3a; Gulliver, Osserman and Royden (Amer. J. Math. 95, 1973) for the local form of branch points. The choice of sources and locators is the author's.

## C02 — The description understates this folder's change

The description's opening says the pull request adds "sections of definitions, each with a few basic checks", its list of targets "Beyond basic checks" names only RiemannianGeometry sections, and its one line on existing text here is "MinimalSurfaces 6.3 and 6.5 cite R5a.4, and 12.1 cites R5a.5", under "Everything else is new text". At this head three sections of this folder ask for proofs: 6.3b for the local form of branch points (through the similarity principle and the regularity of ∂̄) and the extended normal bundle; 6.3c for the smooth extension of the second-variation density and the pointwise second-variation identity; 6.3d for the invariance of the index under cutoffs at the branch points. Existing paragraphs also change beyond those three citations: the MS2 and MS6 bullets of the scope, the boundaries with the parent and with PseudoholomorphicCurveAnalysis, the conventions, MS1's lines on S5, S6 and R4.3, both supplier lists, How to read the build, the end of 6.1, and the Examples and Dependencies of Layers 2 and 6.

The description would be accurate with two additions. In "Beyond basic checks": "the MinimalSurfaces sections set as targets 6.3b's local form of branch points and extended normal bundle, 6.3c's second variation across branch points, and 6.3d's invariance of the index under cutoffs there". In the notes on existing text: "existing paragraphs of MinimalSurfaces' scope, conventions, supplier contracts and layer summaries gain sentences pointing to the new sections".

## N01 — Some Checks and comparisons in the new sections use sections their `*Needs:*` lines do not list

The Checks of 6.3a and 6.3d use 6.5 (the nullity of `Sⁿ_eq`, the index of the Clifford torus, the stability of `ℝP²`); the Checks of 6.3b use 2.1 and MS8's example; 6.3d's statement compares with MS7 and 7.8. No cycle arises, since 6.5 needs only 6.1 and 6.3. Listing them marked "(Checks only)" would complete the lines.

## N02 — Untouched text: the Lean statements of 4.2 and 5.1 do not assume the source surface Hausdorff

`range_eq_plane_of_minimal_of_nonneg` and `exists_sq_mul_hessianCoordNormSq_le_lintegral` (`Suggested.lean`, lines 55 and 89) carry `[TopologicalSpace S]` with no `[T2Space S]`, while the README's surfaces are Hausdorff. Both statements stay true; adding the binder would make the two agree. The file is unchanged since the merge base.

## Previous findings

- The previous report (at `7da0b3f`) raised no finding. This folder is unchanged since that head; the commits since then change GeometricMeasureTheory and Poincare3D only.
- Its C01 (no sources on the new sections): not repaired; raised again as C01, with one candidate now read.
- Its C02 (the description): partly repaired. The description now lists the RiemannianGeometry targets that go beyond basic checks, but not this folder's, and not the changes to this folder's existing paragraphs; raised again as C02.
- Its N01 and N02: not repaired; carried under the same numbers.

## Verified sound

| Statement | Instance | Roadmap side | Computed side | Result |
|---|---|---|---|---|
| 2.7 change of centre, `n ≥ 3` | `x = x′ + o′` | `c_j ↦ c_j + (2−n) a o′_j`; a, b kept | `|x′+o′|^(2−n) = |x′|^(2−n) + (2−n)⟨x′,o′⟩|x′|^(−n) + O(|x′|^(−n))`; `c_j` term moves by `O(|x′|^(−n))` | holds |
| 2.7 change of centre, `n = 2` | `x = x′ + o′` | `c_j ↦ c_j + a o′_j` | `log|x′+o′| = log|x′| + ⟨x′,o′⟩|x′|^(−2) + O(|x′|^(−2))` | holds |
| 2.7: w determines a, b, `c_j` | rays `t e_j` | determined | `b = lim w`; `a = lim |x|^(n−2)(w−b)`; `c_j = lim t^(n−1)(w(te_j) − b − a t^(2−n))`; `n = 2`: `a = lim w/log|x|` | holds |
| 2.7: sub-ends | `E′ ⊂ E`, new compact `C′` | regular at infinity | graph over `|y−o| > R′` is connected (`n ≥ 2`), misses `f(C′)` for large R′; rest of E is relatively compact by properness, so it lies in E′ | holds |
| 2.7 catenoid Check | `ε = ρ⁻²` | `arccosh ρ = log 2ρ − 1/(4ρ²) + O(ρ⁻⁴)` | `log((1+√(1−ε))/2) = −ε/4 − 3ε²/32`; `a = ±1`, `b = ±log 2` | holds |
| 2.7 radial graph, `n ≥ 3` | `w′ = (r^(2n−2) − 1)^(−1/2)` | `r^(n−1) w′ (1+w′²)^(−1/2) = 1` | `1 + w′² = r^(2n−2)/(r^(2n−2) − 1)`, so `w′/√(1+w′²) = r^(1−n)` | holds |
| 2.7 higher catenoid | n = 3 | `h = 1.3110`; `a = ∓1/(n−2)`, `b = ±h` | `K(1/√2)/√2 = 1.8541/1.4142 = 1.3110`; `∫_r^∞ s^(1−n) = r^(2−n)/(n−2)`; `4 − 3n ≤ −n` iff `n ≥ 2`; `φ′² = φ^(2n−2) − 1` | holds |
| 2.7 helicoid Check | every plane Π | not regular at infinity | Π not vertical: the axis; Π with normal `(cos t₀, sin t₀, 0)`: the line at height `t₀`, whose projection to Π is one point | holds |
| 2.7 tilted plane | `{x₃ = x₁}` over `{x₃ = 0}` | no expansion; regular over itself | `w = x₁` is linear, not `a log|x| + b + o(1)`; `w ≡ 0` over itself | holds |
| 6.3a sphere, flat torus | `Sⁿ_eq`; `Tⁿ × {t}` | nullity `n+1`; 1 | `−J = −Δ − n`, eigenvalue n of multiplicity `n+1`; `J = Δ`, kernel the constants | holds |
| 6.3a cover Check | `τ(x,y,t) = (x+½, y, −t)` on `T³` | Σ one-sided, nullity 0; double cover nullity 1 | τ free (x shifts), `τ² = id`; τ-odd constants are 0; all constants on the cover | holds |
| 6.3b change of coordinate | `z = z(w)` | factors `z′²`, `|z′|²` | `u_w = z′u_z`; `D_(w̄)u_w = conj(z′)·z′·D_(z̄)u_z` | holds |
| 6.3b mean curvature | `e₁ = u_x/√λ`, `e₂ = u_y/√λ` | `(D_xu_x + D_yu_y)^⊥/(2λ)` | R5a.2: `H = tr B/2`; tangential part: `⟨D_xu_x + D_yu_y, u_x⟩ = ½∂_x(|u_x|² − |u_y|²) = 0` | holds |
| 6.3b local form via PH3.5 | `ξ = u_z ∈ ℂ^m`, `J = i` | `u_z = z^k ψ`, ψ smooth | PH3.5's equation with matrix 2C; `ξ = Φσ`, `σ = z^kσ₁`, `ψ = Φσ₁`; bounded ψ solves weakly across p (cutoff term `O(ε)`) | holds |
| 6.3b extended bundle | `u_z = z^k ψ` | `λ = 2|z|^(2k)|ψ|²`; `(D_zu_z)^⊥ = z^k(D_zψ)^⊥` | `2λ = 4|u_z|²`; `(k z^(k−1)ψ)^⊥ = 0` since ψ lies in `T̄ ⊗ ℂ` | holds |
| 6.3b Checks | `(Re z², Im z², 0)`; `(z², z³)` | `z(1,−i,0)`; `½z(2,−2i,3z,−3iz)` | `∂_z Re z² = z`, `∂_z Im z² = −iz`; `(z, −iz, 3z²/2, −3iz²/2)` | holds |
| 6.3b conformality control | `(x, y, x² − y²)` | 2.1's left side `8(y² − x²)` | `Δw = 0`; `−(4x²·2 + 4y²·(−2))` | holds |
| 6.3b helicoid | `ũ(s+it)` | conformal, harmonic, equivariant | `|ũ_s|² = |ũ_t|² = cosh² s`; `ũ_ss + ũ_tt = 0`; `ũ(z+2πi) = ũ(z) + (0,0,2π)` | holds |
| 6.3c coordinate formula | V, W normal | last term `(8/λ) Re(c d̄)` | `(D_zũ_z)^⊥ = ½(II_xx − i II_xy)`; `Σ_ab A_ab B_ab = 2(A_xxB_xx + A_xyB_xy) = 8 Re(c d̄)`; agrees with Ejiri–Micallef (2.27) | holds |
| 6.3c smooth extension | near a branch point | `4 Re(a b̄)/|ψ|²` | `8|z|^(2k) Re(a b̄)/(2|z|^(2k)|ψ|²)` | holds |
| 6.3c pointwise identity | normal V, `H = 0` | `q(V,V) + div(Z^⊤) dμ` | `div_Σ V = 0`; `Σ⟨D_iV,e_j⟩⟨D_jV,e_i⟩ = Σ⟨II_ij,V⟩²`; `div_Σ Z^⊥ = −⟨Z^⊥, tr II⟩ = 0` | holds |
| 6.3c sphere Checks | `S²_eq`; its `z²` cover | −8π; −16π | `q = (0 − 2 − 0) dμ`; areas 4π and 8π; −8π is 6.4's `Q(1)` | holds |
| 6.3c catenoid Check | MS7's `ν = (−cos θ, −sin θ, sinh v)/cosh v` | `−½`; `2 cosh⁻² v dv dθ` | `⟨ũ_vv,ν⟩ = −1`, `⟨ũ_θθ,ν⟩ = 1`, `⟨ũ_vθ,ν⟩ = 0`; `(8/cosh² v)·¼`; `|A|²λ = 2cosh⁻⁴ v · cosh² v` | holds |
| 6.3d cutoff invariance | admissible V, Surfaces §6.2 cutoffs | `Q_ρ((χ_ε∘π)V) → Q_ρ(V)` | `|dχ|²|V|²` term `≤ sup|V|² E(χ_ε) → 0`; cross term by Cauchy–Schwarz; negative definiteness on finite-dimensional E is open | holds |
| 6.3d covers | degree d | Q multiplied by d | u unstable gives `u∘p` unstable; converse fails (`ℝP²` row) | holds |
| 6.3d sphere Checks | covers in `S² × S¹`, `S³` | stable; `Q = −16π` | `∂_θ` parallel, `II = 0`, `Rm(∂_θ,·,·,∂_θ) = 0`; `−2·8π` | holds |
| 6.3d `ℝP²` cover | `S² → ℝP³` | index 1; `Q(1) = −8π` | `j(j+1) − 2 < 0` only at `j = 0`; `−2·4π`; odd functions have `λ ≥ 2` | holds |
| 6.3d Clifford lift | `ℂ → S³`, `λ = ½` | index 5; lift index ∞ | `(|A|² + Ric)λ = 4·½ = 2`; `a² + b² < 2` for 5 integer pairs; `(π/L)²(a²+b²) − 2 < 0` for about `L²` modes | holds |
| 6.3, 6.5 with R5a.4 | `ℝPⁿ ⊂ ℝP^(n+1)` | double cover `Sⁿ_eq`, τ antipodal | R5a.4: `S(ν_f)`, `τ(u) = −u`, `ν̃(u) = u`; `p ↦ ±e_(n+2)` identifies them | agrees |
| 12.1 with R5a.5 | compact embedded limit | normal graphs for large j | R5a.5, third item: M compact, f an embedding, then `F_v` is an embedding for `C¹`-small v | agrees |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.7 | RiemannianGeometry §R5a.2 | yes | yes: `H = (tr B)/m`, minimality is `H = 0` | |
| 6.1 | RiemannianGeometry §R5b | yes | yes: the index form `Q(V,W)` on normal sections and the Dirichlet realization of `−J^⊥` on a relatively compact smooth domain | unchanged citation; the added sentence of 6.1 points to 6.3c, 6.3d, and the parent's R5b carries the matching sentence |
| 6.1 | RiemannianGeometry §R5c | yes | yes: the closed case `∂D = ∅`, the index on smooth sections, regularity of eigensections at every order | unchanged citation |
| 6.3 | RiemannianGeometry §R5a.4 | yes, added by this pull request | yes: `S(ν_f)`, τ, ν̃ | |
| 6.3 | RiemannianGeometry §R5b, §R5c | yes | yes: scalar form, deck-odd sections; index on smooth sections | unchanged citations |
| 6.3b | HopfRinow Layer 1 | yes | yes: covariant derivative along a curve | |
| 6.3b | RiemannianGeometry §R4.3 | yes | yes: universal covering manifold on `TauCeti.UniversalCover` | |
| 6.3b | RiemannianGeometry §R5a | yes | yes: induced metric, normal bundle, normal connection | |
| 6.3b | RiemannianGeometry §R5a.2 | yes | yes | |
| 6.3b | PseudoholomorphicCurveAnalysis §1.2 | yes | yes: embeddings and products | |
| 6.3b | PseudoholomorphicCurveAnalysis §2.4 | yes | yes: isothermal coordinates, Riemann surfaces | |
| 6.3b | PseudoholomorphicCurveAnalysis §3.2 | yes | yes: weak regularity for ∂̄ | |
| 6.3b | PseudoholomorphicCurveAnalysis §3.5 | yes | yes: vector similarity principle, isolated zeros, unique continuation | used with `J = i`, C smooth |
| 6.3c | RiemannianGeometry §R5b | yes | yes: polarized second variation, same sign of the curvature term | |
| 6.3d | Surfaces §5.1 | yes | yes: conformal invariance of the Dirichlet energy | |
| 6.3d | Surfaces §6.2 | yes | yes: product cutoffs at finitely many points, `E(χ_ε) → 0` | |
| 6.5 | RiemannianGeometry §R5a.4 | yes | yes | |
| 12.1 | RiemannianGeometry §R5a.5 | yes, added by this pull request | yes | |

Downstream use: Poincare3D §9.5's branched minimal sphere, 5 clauses: Riemann sphere → PseudoholomorphicCurveAnalysis §2.4; smooth map with covariant derivatives along coordinate curves → HopfRinow Layer 1; weak conformality and harmonicity → 6.3b; branch points → 6.3b; stability → 6.3d. Poincare3D §9.5 at this head defines the surface-target case itself, outside 6.3b's range `m ≥ 3`, and does not contradict it.

- Source locators: the changed text adds none. One text was read as a candidate for C01: EM08 (Ejiri–Micallef, arXiv:0708.2188v1), lines 191–195 (§2, p. 5) and 296–335 (formula (2.27), p. 7).
- Library declarations opened at the pins: 6. `TauCeti.UniversalCover.instChartedSpace`, `instIsManifold`, `isLocalDiffeomorph_proj` (`Geometry/Manifold/Instances/UniversalCover.lean`); `TauCeti.UniversalCover.deckFundamentalGroupEquiv : deck proj ≃* (FundamentalGroup X x₀)ᵐᵒᵖ` (`AlgebraicTopology/UniversalCover/Deck/FundamentalGroup/UniversalCover.lean`); `TauCeti.Manifold.integral_divergence_eq_zero`, for a `C¹` compactly supported field (`Geometry/Manifold/Riemannian/DivergenceTheorem/Basic.lean`).
- Cross-roadmap citations resolved: 17 rows above. Poincare3D §9.5 cites 6.3b and the parent's R5b cites 6.3c and 6.3d; both agree with the sections.
- Record: 11 layers at the merge base and at this head; no heading removed, 5 added; no Lean declaration changed.
- Automatic checks: all pass. The dependency check printed `depcheck: 24 roadmaps, 103 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Nothing changes outside the pull request's own folders.
- Elaboration: `Suggested.lean` gives five `sorry` warnings (lines 55, 89, 116, 138, 158) and nothing else. The file is unchanged since the merge base, so the one-tactic probe and the binder comparison of the earlier reviews stand.
- Overlaps: no other open pull request changes this folder; no cited id is dropped; no id is added twice.

Overlap check: read RiemannianGeometry (main, and this pull request's R5a.4, R5a.5, R5b), PositiveMass, Varifolds, GeometricCurrents and RicciFlow (open), and Surfaces (main). Shared objects: the two-sided double cover (owner R5a.4, cited by 6.3 and 6.5); normal graphs (owner R5a.5, cited by 12.1); branched minimal immersions (owner 6.3b, cited by Poincare3D §9.5); the cutoffs at finitely many points (owner Surfaces §6.2, cited by 6.3d).

Source independence: changed passages only. 2 passages (6.3b's extended normal bundle, 6.3c's coordinate formula) compared with 1 source (EM08), none shared: the terms and the form of the formula differ. The new sections cite no source themselves. Largest share: Chodosh, about 60 of about 170 locators, unchanged since the change adds none. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 8–12 reach the Choi–Schoen compactness theorem (1985); 7.4–7.5 give Schoen's curvature estimate (1983) by Lynch's route; 7.8 is Simon's strict stability. The new 6.3b supplies Poincare3D §9.5's branched minimal spheres for Morgan–Tian's Lemmas 18.10–18.11. This rests on the README and on Poincare3D at this head.

## Not verifiable

- Schoen 1983 (J. Differential Geom. 18), White 1991 (Indiana Univ. Math. J. 40) and Gulliver–Osserman–Royden 1973 (Amer. J. Math. 95), named in C01 as candidates: not opened. The earlier review found no legal copy of Schoen's paper, and the other two were not sought again. The README does not cite them.
- [Simons] §5, the source of 6.5: no legal copy (Ann. of Math. 88), as in earlier reviews. The change to 6.5 is the parent citation only, checked against R5a.4.
- Of the seeded sample, 2.1, 3.5, 4.1, 6.4, 7.2, 7.3, 7.4, 7.7, 9.2, 9.3 and 10.5 lie in text the change neither touches nor affects; their locators were not opened again.

## Source issues

- **Misprint** in EM08 at §3, proof of Theorem 1.1, p. 8 of arXiv v1: the source says the negativity of the energy Hessian on the lifted subspace follows from Lemma 2.1; it should be Theorem 2.1, there being no Lemma 2.1; affects nothing.

## For the human reviewers

- Not tested: 2.7 and 6.3a–6.3d cite no source, so their wording could be compared only with one candidate text (Ejiri–Micallef, arXiv:0708.2188, for 6.3b–6.3c). Schoen 1983, the evident origin of 2.7's expansion, has no legal copy.
