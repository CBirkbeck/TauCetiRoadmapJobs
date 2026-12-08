# Review of SingularRicciFlows (pull request #4719 at 5353de1)

**Verdict:** needs changes

**Summary.** Needs changes, for three findings. The classification theorem of §2.3 asserts a universal noncollapsing constant for the round spherical space forms, which is false and which the Check of the same section refutes (it reproduces a slip in the source). The one open finding of the previous review is only partly repaired: §7.3 items 3 and 7 still rest, for reducible manifolds, on a target that the README itself says has no route; a route that avoids that target is proposed below. A sentence of the Conventions claims every statement is independent of the choice of curvature scale, and two statements of the roadmap are not. There are also one small correction and one format note, and two facts for the human reviewers.

## R01 (P1) — §2.3 asserts a universal `κ₀` for the round quotients `S³/Γ`, which have none

The classification (line 373) ends "and in cases 1–3 it is a `κ₀`-solution", and case 2 is "an isometric quotient of the round shrinking sphere". An implementer would be asked to prove a false clause, and a consumer of the classification would get a uniform volume bound on lens spaces that does not exist.

On the round `S³/Γ` of curvature 1 the curvature tensor has norm `2√3`, so the noncollapsing condition applies at `r = 12^{−1/4} ≈ 0.54`, where the ball has volume at most `vol(S³/Γ) = 2π²/|Γ|`; hence `κ ≤ 2π²/(|Γ| r³) ≈ 127/|Γ| → 0`. The README says the same three times: §2.1 ("a `κ₀`-solution or homothetic to a quotient of the round shrinking sphere", Bamler–Kleiner 2022, Lemma C.1(a)), the Check of §2.3 itself (lines 386–388: round quotients "have no common noncollapsing constant"), and the supplier Poincare3D §4.2 ("a universal positive `κ₀` applies outside the round spherical-spaceform branch"). The clause is taken from the last sentence of Bamler–Kleiner 2019, Theorem 3.2, which has the same slip (see Source issues).

Smallest change: "in cases 1, 3 and 4 it is a `κ₀`-solution" (Lemma C.1(a) covers case 4, which is not a round quotient), and in the Check "asserted only outside case 2".

## R02 (P2) — For reducible `M`, §7.3 items 3 and 7 rest on a target that the README says has no route (previous R01, partly repaired)

What is repaired: item 7 now needs only `T_ext(h) < ∞` for each `h` plus upper semicontinuity, and the semicontinuity argument (lines 892–901) is sound: I checked it against Bamler–Kleiner 2019, Definitions 3.33–3.34, Lemmas 3.27(a) and 3.35, and recomputed the extinction bound `T + (3/2) r²` from `R ≥ r^{−2}`. Item 3 no longer claims the dependence on three bounds. The Morgan–Tian citations of §7.2 item 2 are all correct at their locators.

What remains: §7.2 (lines 814–817) says "For reducible `M` the parameter-uniform form is a target owned here; the route of the previous paragraph does not give it", and §7.3 (line 902) "for reducible `M` the first step rests on the target of §7.2 item 2". Item 7 is stated for connected sums of spherical space forms and copies of `S² × S¹`, all reducible or `S² × S¹` except a single space form, and the consumer needs exactly these (`S² × S¹`, `RP³ # RP³`, and Bamler–Kleiner 2019, Theorem 8.1). No cited source proves the target: Perelman 2003b §1.5 and Morgan–Tian §2.4 wait for a last essential surgery whose time depends on the flow, and Bamler–Kleiner 2017 (proof of Theorem 2.16(3)) asserts the uniform time by citation. I agree with the README that Morgan–Tian's route does not give it: the least sphere area can jump up at an essential surgery. (Read with positive scalar curvature, the Summary's bullet is supported by §4.1 alone; item 7 has no such hypothesis.)

A route that avoids the target, which I checked step by step but which is in no source, so please verify it: induct on the number `n(M)` of prime summands, on the singular flow rather than on surgery flows. (a) Until the first homotopically essential surgery, Morgan–Tian's Lemma 18.11 and its proof apply from time 0 (every surgery so far is along trivial spheres, so the `(1 + η)`-Lipschitz homotopy equivalences exist), giving `W₂(t) ≤ w₂(t)` with `w₂(0) = W₂(g₀)`; so if `π₂(M) ≠ 0`, in every surgery flow from `g₀` the copy of `M` is cut along an essential sphere or removed before `t* = t*(W₂(g₀))`, namely once `(1 + 4t)^{1/4} > 1 + W₂(g₀)/4π`. This bound is independent of the surgery parameters. (b) Take a non-singular time `t₁ > t*` (§4.4). Each component of `𝓜_{t₁}` is closed, so by §5.3's convergence of surgery it is a whole component of the time-`t₁` slice of a surgery flow, hence `S³` or a manifold with fewer prime summands than `M`. (c) `𝓜_{[t₁, ∞)}` is the singular Ricci flow of its finitely many components; apply the induction hypothesis to each, with the irreducible case (which has a route, lines 808–814) as the base. This gives item 3 and the first step of item 7 for every `M`. If it holds up, replace the reducible parameter-uniform target by statement (a) and this induction; otherwise the two items need another route or a narrower statement.

## R03 (P2) — Conventions 3 claims every statement is invariant under changing the curvature scale; two are not

Lines 93–94: "Every statement of this roadmap is invariant under replacing `ρ` by another function with this two-sided bound, after changing constants." An implementer who takes this at its word and uses `ρ′ = |Rm|^{−1/2}` loses two statements.

§1.2 states `ρ = R^{−1/2}` at points satisfying the canonical neighbourhood assumption. With `ρ′` this becomes `R = c ρ′^{−2}` with `c = R/|Rm|`, which is 1 on the round cylinder and `6/√12 = √3` on the round sphere: no change of constants restores an identity, and §7.3's route for item 7 uses the identity. And §4.3's Bryant-like geometry (Bamler–Kleiner 2019, Lemma 3.32) has the hypothesis that the scale has not decreased, which is not invariant; the source says after the lemma that another choice of `ρ` would need a more complicated wording. Bamler–Kleiner 2022 (after (5.3)) claim the invariance only for their main results of §1.3.

Smallest change: restrict the sentence to the definitions of Layer 1 and the theorems of §5.3, and say that the identity of §1.2 and the hypothesis of the Bryant-like geometry statement use this particular `ρ`.

## C01 — The Check of §3.1 uses the distance function as a control function, which the definition does not allow

Lines 414–416: "With `ψ` the distance from a fixed point, Theorem 2.5 recovers Hamilton's compactness theorem". Kleiner–Lott's Definition 2.1 requires `ψ` smooth with `|∇^k ψ| ≤ C_k(ψ)`, and the distance from a point is not smooth at the point or on its cut locus; their Example 2.3 says only that `Rm` is controlled by it. Say "with `ψ` a smoothing of the distance from a fixed point with controlled derivatives".

## N01 — §5.1 gives §6.5 as the place of definitions that are in §6.6

Bamler–Kleiner 2022, Definitions 6.16, 6.18, 6.19, 6.21 and Lemma 6.23 are in §6.6 (maps between Ricci flow spacetimes); line 570 and the bracket of lines 575–578 would read "§§6.5–6.6".

## Verified sound

Earlier findings at this head. Previous R01: partly repaired (R02 above; "`T_ext` is upper semicontinuous on `Met(M)`" is new and sound, "a target owned here; the route of the previous paragraph does not give it" remains). Previous C01: repaired ("whose initial slice has finite volume, and whose scalar curvature is proper and bounded below … (Proposition 5.11, hypotheses (a)–(d))"). Previous C02: repaired ("for `ε ≤ ε₀(n)` and `K₀ > 0`"). Previous N01: repaired (`metricScalar` no longer declared). Previous N02: repaired (Definitions 1.12, 6.9, 6.16, 3.33 and Remarks 4.8, 4.17 listed; 6.1 and Lemma 6.3 dropped). Previous N03: repaired ("`T ≥ 0` … `{ρ ≥ r, t ≤ T}`").

| Statement | Instances tried | Values computed (README / source or Lean) | Result | Change |
|---|---|---|---|---|
| §1.2 curvature scale, completeness, closeness (BK19 Def 3.18, Lemma 3.20; BK22 Defs 5.4, 5.6) | shrinking S³; cylinder; round sphere | S³: ρ → 0 forward, backward worldlines end in 𝓜₀; R/\|Rm\| = 1 on cylinder, √3 on sphere | definitions match; invariance sentence fails | R03 |
| §1.5 spacetime of a surgery flow (BK22 §1.2, footnote after Def 5.4, after Def 5.7) | no surgery; extinction | source: cδr-complete with suitable cutoff; scales (10h, r), h ≤ δ²r; README the same | as stated | none |
| §2.2 Bryant soliton (BK22 Lemma B.1, Prop C.3; BK19 Lemma 3.8; Brendle 2013 Thm 1.1) | shrinking cylinder | cylinder R = 2/(1 − 2t), ∂_t R = 4/(1 − 2t)² > 0; (B.5) R ~ σ⁻¹, (B.10) w ~ √σ | as stated | none |
| §2.3 classification and compactness (BK19 Thms 3.2, 3.3; BK22 Lemma C.1(a)) | S³/Γ, \|Γ\| → ∞; RP² × ℝ | \|Rm\| = 2√3, r = 0.54, κ ≤ 127/\|Γ\| → 0; Lemma C.1(a) excludes round quotients | "cases 1–3" false for case 2 | R01 |
| §3.1 controlled manifolds (KL Def 2.1, Thm 2.5, Def 2.19, Thm 2.20, Lemma 2.26) | ψ = distance; ψ constant | Def 2.1 needs ψ smooth and controlled; distance not smooth; Thm 2.5(1),(3) as README | theorem as stated; Check imprecise | C01 |
| §3.2 surgery estimates (KL Lemmas 3.1, 3.3, Props 3.5, 3.11) | — | 3.3: point with R ≤ R₀/3, bound ½CR₀, curve length ≤ ½C(R₀^{−1/2} + R₀⁻¹); 3.11: V_{≥R} ≤ (ε₁(R) + ε₂(δ(0)))V(0) | as stated | none |
| §4.1 maximum principle, extinction (KL Lemmas 5.1, 5.5) | n = 3; R ≥ a; unit S³ | −C/(1 + (2/3)Ct); φ = −a/(1 − 2at/3) solves φ′ = −(2/3)φ²; a = 6 gives 1/4 | true | none |
| §4.2 volume (KL Lemma 5.7, Prop 5.11; KL II Thms 1.1, 1.2) | — | 5.11 (a)–(d) all four now stated; (4) absolutely continuous, (5) upper bound on increments | as stated | none |
| §5.2 comparison construction (BK22 Defs 7.2–7.5, Props 9.1, 9.3, 10.1, 10.3, 11.1, 12.3, 12.22, Thm 9.8) | — | each item exists under the cited number with the cited title | as stated | none |
| §5.3 uniqueness, stability (BK22 Thms 1.3, 1.5 with Addendum, 1.7, Cors 1.4, 1.6; BK19 Defs 3.33, 3.34, Lemma 3.35) | λ²g_{S³}; surgery spacetime | (0,T)-complete, scales (0, r); \|Rm\| ≥ ε⁻² off U, ≥ δ⁻² off Û; flow (λ² − 4s)g | as stated | none |
| §6.1 families (BK19 Defs 4.4, 4.10, 4.13, 4.16, 4.19, Lemmas 4.6, 4.12, 4.15, 4.20, 4.22, Cor 4.24) | — | every cited number exists with the cited subject | as stated | none |
| §6.2 families of flows (BK19 Thms 4.1–4.3) | λ(s)²g_{S³} | 4.3: chart, compact K, {ρ ≥ r, t ≤ T}; extinction λ(s)²/4 continuous | as stated | none |
| §7.1 hyperbolic stability (Bamler 2010 Thm 1.1; BK17 §6 (i)–(iii)) | exact hyperbolic; genus ≥ 2 | g_t = (1 + 2(n−1)t)ḡ, quotient by 2(n−1)t → ḡ; g_t = (1 + 2(n−1)t)·g̃_τ in general | as stated | none |
| §7.1 almost flat (BK23 Thm 2.8, Lemma 2.9) | flat torus; K₀ = 0 | source: K₀ > 0 assumed, (1)–(4) as README; flat: 0-almost flat, static | as stated | none |
| §7.2 extinction with surgery (Perelman 2003a §6.1, 2003b Thm 1.1, Lemma 1.2, §§1.3–1.5; Morgan–Tian Ch. 18; Bamler 2018 Thms 1.1, 1.4; KL collapsed Thm 1.3) | S² × S¹; N₁#N₂#N₃ | 3/(2·2) = 3/4 ≥ 1/2; W₂′ ≤ −4π − ½R_min W₂; T₀ "depending on (𝓜, G)"; π₃(M) → π₃(C) zero when π₁(M) infinite | item 2 as sourced; reducible uniform form has no route | R02 |
| §7.3 long-time structure (BK17 Thm 2.16 and proof; BK23 Thm 2.6, Lemma 2.7; BK19 Thm 3.30) | S³; Heisenberg nilmanifold; R ≥ r⁻² | ω = 0, fill empty; torus bundle is Haken; 3/(2r⁻²) = (3/2)r²; proof of 3.30 is a pointer | items 1–6 as sourced; items 3, 7 unsupported for reducible M | R02 |
| Lean `ricciFlow_tendsto_hyperbolic` | M = ∅; n = 3; `simp`, `rfl`, `infer_instance` | ∅: one metric, true; κ = −1 gives sec = −1; factor (4·max t 1)⁻¹; no tactic closes it | matches §7.1 | none |
| Lean `ricciFlow_almostFlat_stable` | n = 0, 1, 2; same probes | point and circle static; n = 2: Gauss–Bonnet forces χ = 0 for small δ; no tactic closes it | matches BK23 Thm 2.8 | none |
| Lean `IsAlmostFlat`, `metricDiam` | flat torus; unit S³; disconnected M | 0; π² ≈ 9.87; diameter ⊤ excluded by the first clause | determine the object | none |

- Source locators read against the text this round: about 90, in 16 sources (Kleiner–Lott I and II, Bamler–Kleiner 2017, 2019, 2022, 2023 and the rotational symmetry paper, Brendle 2013, 2019, 2020, Bamler 2010 and 2018, Perelman 2003a and 2003b, Colding–Minicozzi, Morgan–Tian, Kleiner–Lott on collapsing).
- Library declarations opened at the pins: `Bundle.ContMDiffRiemannianMetric.IsConstantCurvatureTensor` (`R(w,u)v = κ(⟪u,v⟫w − ⟪w,v⟫u)`), `chartCkTopology`, `chartC2Topology`, `chartCInftyTopology`, `rescaleHomeomorph`, `Diffeomorph.pullbackMetricHomeomorph`, `TauCeti.Diff`, `Orientable`, `HasGeometricStructure`, Tau Ceti's Riemannian `hessian` and `riemannianVolume`, Mathlib's `Manifold.riemannianEDist`. No Ricci flow, almost-flat predicate, injectivity radius or spacetime carrier at the pins.
- Cross-roadmap citations resolved on main: Poincare3D §§1.3, 2.2–2.4, 3.2, 3.3, 4.1, 4.2 (with its Check on quotient orders and its `κ₀` alternative), 5.1, 5.2, 6.1, 6.2, 7.1, 7.2, 8.1, 9.5, 9.6, 11.1, 11.2, 12.1; RicciFlow §§1.4, 2.4, 3.1, 7.1 and its five definitions, restated here with identical bodies; RiemannianGeometry R1, R4; GeometricTopology §§1.4, 8.2, 8.3, 8.6; DifferentialGeometry Layers 3, 5.
- Elaboration of `Suggested.lean`: `sorry` the only warnings (two). Elaborated types compared with the README: both theorems keep `[I.Boundaryless]`, `[CompactSpace M]` and the dimension hypothesis; the definitions drop only instances their types do not mention. One-tactic probes (`simp`, `rfl`, `infer_instance`) close neither theorem.
- Dependency check: `depcheck: 45 roadmaps, 193 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Pull-request text: title and description agree with the head (a new roadmap; suppliers Poincare3D and RicciFlow; consumer DiffeomorphismGroupsOfThreeManifolds); no correction.
- Downstream use: existence and uniqueness of the singular Ricci flow of a closed orientable `(M, g)`, 8 clauses: manifold → Conventions 1; spacetime → §1.1 (Poincare3D §3.2); completeness → §1.2; κ-solution and canonical neighbourhoods → §1.3 (Poincare3D §4.1); singular Ricci flow → §1.4; isometry → §1.1; existence → §3.3 with §4.3; uniqueness → §5.3. Continuous family of singular Ricci flows (BK19 Thms 4.1–4.2), 5 clauses: family of Riemannian manifolds → §6.1 (`TauCeti.Diff`); family of spacetimes → §6.1; fibres → §1.4; existence → §6.2 ← §5.3; uniqueness → §6.2.
- Downstream use: uniform extinction over compact `K` (§7.3 item 7), 5 clauses: `M` → GeometricTopology §1.4; `K` → `chartCInftyTopology`; flow → §§1.1, 1.4; extinct → §1.4; `T_ext` → semicontinuity §7.3 (sound), finiteness for reducible `M` → no provider (R02). None of the three is statable in Lean at the pins: no spacetime carrier in Mathlib, Tau Ceti or Poincare3D's Lean file, as the module docstring says.

Overlap check: read DiffeomorphismGroupsOfThreeManifolds (open), Poincare3D (main), RicciFlow (main), RiemannianGeometry (main). Spacetime carrier, ancient κ-solutions with pointed compactness, surgery flows, simply connected extinction: Poincare3D, cited. Closed-manifold Ricci flow and DeTurck gauge: RicciFlow, cited. Injectivity radius for a fixed metric: RiemannianGeometry R4, cited; its continuity in the metric: here. Singular Ricci flows, κ-solution classification, Bryant soliton, families, almost-flat and hyperbolic stability: here, and DiffeomorphismGroupsOfThreeManifolds Layer 6 cites this roadmap as their owner. No roadmap on main mentions singular Ricci flows, the Bryant soliton or Guzhvina's theorem. Nothing with two owners.

Source independence: 16 passages compared with 8 sources, none copied; the closest are theorem statements in condensed form (§7.3 items 1–3 against Bamler–Kleiner 2017, Theorem 2.16), which the mathematics forces. Largest share Bamler–Kleiner 2019, 28 of 120 source citations; contents compared with Bamler–Kleiner 2019: its §3 runs κ-solutions, definition, existence and uniqueness, scale, properties, stability, against Layers 1–5 here in another order and with other sources; only Layer 6 corresponds to its §4: independent.

Research link: Layers 3, 5 and 6 are Kleiner–Lott's existence theorem (2017), Bamler–Kleiner's uniqueness and stability theorems (2022) and their families theorem (2019), the inputs of Bamler–Kleiner's generalized Smale conjecture papers (2017, 2023) and their contractibility paper (2019). Basis: the README overview and Bamler–Kleiner 2019 §§1, 3, 4 and 8.

## Not verifiable

- Ye 1993 (Trans. AMS): not fetched; the README gives it no locator, and the closed case was checked against Bamler 2010, Theorem 1.1, which attributes it to Ye.
- Ehrlich 1974 (§1.4): not opened this round; the passage is unchanged since the previous review, which read it.
- Bryant's 2005 notes: not opened (an author's page, not fetched); the properties used were checked in Bamler–Kleiner 2022, Lemma B.1.
- Kleiner–Lott 2008, §§87–91: only the section titles were matched; Proposition 90.1's statement was not compared.
- Bamler's papers A–D and the items (e1)–(e9) of Bamler 2018, Theorem 1.4: not compared.
- Journal numbering of the cited papers: only the arXiv versions the README cites were read.

Automatic checks set aside as false positives: the scan for TeX-only syntax flagged `^{h′}` on one line of §7.3 where a code span opened on the previous line wraps across the line break; the flagged text is inside code spans.

## Source issues

- **Error** in Bamler–Kleiner 2019 (arXiv:1909.08710v1) at Theorem 3.2, printed page 8: the source says the solution is a κ₀-solution in cases (a)–(c), which include the round spherical quotients; it should be every case other than (b), as in Bamler–Kleiner 2022, Lemma C.1(a); affects a stated result.
- **Gap** in Bamler–Kleiner 2019 (arXiv:1909.08710v1) at Theorem 3.30, printed page 17: the source proves the uniform extinction bound by pointing to Theorem 2.16(b) of its reference BK17a, which has no such item in arXiv v1; it should give or cite the argument; affects a stated result.
- **Gap** in Bamler–Kleiner 2017 (arXiv:1712.06197v1) at the proof of Theorem 2.16(3), printed page 14: the source asserts a time, uniform over surgery flows from the given initial data, after which components are aspherical or spheres, citing two papers without argument; it should derive the uniformity for reducible manifolds; affects a stated result.
- **Gap** in Bamler–Kleiner 2023 (arXiv:2108.03302v2) at Theorem 2.6(4), printed page 5: the source states the assertion for every compact manifold modelled on Nil but argues only the non-Haken case, where Lemma 2.7 applies; it should assume non-Haken or treat the Haken case; affects nothing.
- **Misprint** in Bamler–Kleiner 2022 (arXiv:1709.04122v2) at Definition 5.6, printed page 28: the source bounds the closeness norm by δ, which is not a parameter of the definition; it should be ε; affects nothing.
- **Misprint** in Bamler–Kleiner 2019 (arXiv:1909.08710v1) after Definition 3.26, printed page 16: the source asserts continuity of a quantity named with the subscript "injrad" that is not defined; it should be the initial condition scale; affects nothing.

## For the human reviewers

- The existence and asymptotics of the Bryant soliton (§2.2) rest on R. Bryant's 2005 notes on the author's web page, which are unpublished; the properties used are also in Bamler–Kleiner 2022, Lemma B.1.
- §7.2 item 2 and §7.3 items 3 and 7 carry, for reducible manifolds, a statement the cited papers assert without proof (R02); whether a roadmap may carry a target whose only route is its own is a scope decision.
