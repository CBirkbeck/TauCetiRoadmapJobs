# Review of SingularRicciFlows (pull request #4719 at 4cfe591)

**Verdict:** needs changes

**Summary.** Four findings block acceptance. First, the initial condition scale is claimed to be continuous in the C² topology. That is false, because the scale involves ∇Rm. Second, the continuity of the injectivity radius in the metric, which the same claim relies on, has no provider. Third, §5.1 writes the Ricci–DeTurck perturbation with g and g′ interchanged. Fourth, Layer 4 states Kleiner–Lott's and Bamler–Kleiner 2019's results for every singular Ricci flow of §1.4; that needs the uniqueness theorem of §5.3, which Layer 4 does not list and which itself depends on §4.3. There are also seven small corrections and three format notes, none blocking. One fact about an unpublished source is left for the human reviewers.

## R01 (P1) — The initial condition scale is not continuous on `Met(M)` in the C² topology

The bullet on the initial condition scale in §1.4 (lines 238–240) asks for a proof that `r_initial` "is continuous on `Met(M)` in the `C²` topology". That cannot be proved. `r_initial` contains `inf |∇Rm|^{−1/3}`, and `∇Rm` depends on third derivatives of the metric.

Counterexample. On a flat three-torus take `g_j = e^{2f_j} g` with `f_j = j^{−5/2} sin(j x₁)`. Then `‖g_j − g‖_{C²}` is of order `j^{−1/2}`, so `g_j → g` in C². For this conformal change `Ric₁₁(g_j) = −2f_j''` to leading order, so `|∇Rm(g_j)|` is at least of order `|f_j'''| ≈ j^{1/2}`. Hence `r_initial(g_j) ≤ (sup |∇Rm|)^{−1/3} → 0`, while `r_initial(g) = inj(T³) > 0`.

Bamler–Kleiner 2019 (after Definition 3.26, p. 16) assert continuity on `Met(M)` with the C^∞ topology fixed in their §2. The smallest change is: "continuous on `Met(M)` in the C³ topology, hence in the C^∞ topology of Conventions 7".

## R02 (P2) — The continuity of the injectivity radius in the metric has no provider

The same bullet (line 240) takes this continuity from "RiemannianGeometry R4, item 6". On main, that item:

- defines `inj(p)` and `inj(M)`;
- proves `inj(M) > 0` on compact manifolds;
- proves that the cut time is continuous in the point, for a fixed metric.

It says nothing about how `inj(M, g)` depends on `g`, and no other roadmap on main or in an open pull request states it. The corrected continuity of `r_initial` rests on this result. The smallest change is to state continuity of `g ↦ inj(M, g)` on `Met(M)` of a closed manifold here as a target, with its topology and a locator, or to name a supplier that owns it.

## R03 (P2) — §5.1 writes the Ricci–DeTurck perturbation with `g` and `g′` interchanged

In §5.1 (line 532), `χ` evolves by `∂_t χ = Δ_{g′, g} χ`, so `χ : M′ → M`, as in Bamler–Kleiner 2022, Definition 6.11. The formula `h = (χ⁻¹)* g − g′` then pulls back a metric on M along a map into M′ and subtracts a metric on M′, so it is not defined.

The source's perturbation is `h_t = (χ_t⁻¹)* g′_t − g_t`, a tensor on M: see §6.5, (6.13)–(6.15), and Lemma A.19; Lemma 6.23 writes it as `φ*g′ − g`. §5.3 already uses that form (`|φ̂* g′ − g| ≤ δ`). The fix is `h = (χ⁻¹)* g′ − g`.

## R04 (P2) — Layer 4 needs the uniqueness theorem of §5.3, which no Layer 4 *Needs:* line lists

§1.4 defines singular Ricci flows in Bamler–Kleiner 2019's form, Definition 3.15. It proves only that Kleiner–Lott's form implies this one (lines 233–236); the converse is stated nowhere. Layer 4 nevertheless states, for every singular Ricci flow, two kinds of results that need the converse:

- **Results Kleiner–Lott prove for their own form.** Their §5.3 opens by restricting to flows "in the sense of Definition 1.6"; this covers Lemmas 5.23 and 5.29, Propositions 5.30–5.32 and 5.38, Theorem 7.1 and Corollary 7.11.
- **Results whose Bamler–Kleiner 2019 proofs go through Bamler–Kleiner 2022, Theorem 1.3.**
  - The proof of Lemma 3.27 first identifies the flow with a limit of Ricci flows with surgery, citing Kleiner–Lott's Theorem 1.3 and Bamler–Kleiner 2022's Theorem 1.3.
  - Theorem 3.28 is proved by the same identification.
  - Theorem 3.31 is proved through Theorem 3.17 or Lemma 3.27.
  - §3.2 of that paper says the two definitions are equivalent because of this uniqueness result.

None of the *Needs:* lines of §4.1 (line 467), §4.3 (line 505) or §4.4 (line 518) lists §5.3. Meanwhile §5.3 (line 620) and §5.2 (line 567) both list §4.3: §5.3's stability bullet uses Lemma 3.27. Writing the missing edge would therefore make §4.3 and §5.3 depend on each other. Anyone implementing Layer 4 from the cited proofs is blocked behind Layer 5, and the consumer roadmap takes Layer 4's statements for every singular Ricci flow.

Smallest change: add to §5.3, after the uniqueness bullet, the target "every singular Ricci flow of §1.4 is, after rescaling to normalized initial data, one in Kleiner and Lott's form". The route is Corollary 1.4 with the existence of §3.3 (Bamler–Kleiner 2019, remark after Definition 3.15). Then do one of the following:

- state Layer 4 for flows in Kleiner–Lott's form and let that bullet carry it over to every singular Ricci flow; or
- move the "every singular Ricci flow" forms of Lemma 3.27 and Theorems 3.28–3.31 into §5.3, after uniqueness and before the stability bullet.

## C01 — Three locators point at the wrong item

- Bad worldlines (§1.1, lines 131–134) are Kleiner–Lott, Definition 1.12. The cited Definition 1.11 defines time-preserving paths and worldlines only.
- Time-preserving and time-equivariant maps (line 146) are Bamler–Kleiner 2022, Definition 6.16. The cited Definition 6.18 covers only the `∂_t`-preserving case.
- In §6.1 (line 646), "the remark before" Corollary 4.24 is Remark 4.23, which is about laminations. The fibre-bundle construction meant is in Remarks 4.8 and 4.17.

Add Definitions 1.12 and 6.16 to the reference list.

## C02 — The parabolic neighbourhood of §1.1 is not the source's, and two notions used with it are undefined

Lines 135–137 take the union only over the points of `B(x, a)` that survive the whole interval. Bamler–Kleiner 2019, Definition 3.24 (and Bamler–Kleiner 2022, Definition 6.9) instead takes, for every point `y` of the ball, the part of its worldline over `[s, s + b] ∩ I_y`.

The two agree on unscathed neighbourhoods, and that is the only case the roadmap uses (§4.3, lines 489–490). But §4.3 also uses "unscathed" and the shorthand `P(x, r) = P(x, r, −r²)`, and neither is defined. Define `P` as the source does, and add those two definitions.

## C03 — §3.1 overstates the domains of the comparison maps in Theorem 2.5

Lines 388–389 say the comparison maps are "defined on growing sublevel sets of ψ". Theorem 2.5(1) gives less: for each `A` and `r`, and for large `j`, the domain contains the `r`-ball about `⋆_j` inside `ψ_j⁻¹([0, A))`. The limit is connected (2.5(3)), so a second component of a sublevel set is never covered. Say instead: "defined, for large `j`, on balls of every radius about the basepoints inside every sublevel set of ψ".

## C04 — "Closed" in §1.1 clashes with Conventions 1

Lines 126–127 call each slice "a closed embedded three-dimensional submanifold". Conventions 1 defines a closed manifold as compact without boundary, and the same bullet says slices may be noncompact. Say "an embedded three-dimensional submanifold, closed as a subset of `𝓜`".

## C05 — The overview omits the discarding of 3-spheres from the long-time headline

Lines 39–41 say that "each time slice fills in to a compact three-manifold … which is irreducible and aspherical after a finite time". §7.3 items 2–3 assert this only after the punctured `S³` components are discarded. Bamler–Kleiner 2017, Theorem 2.16(2), allows all but finitely many components to be punctured `S³`s. Insert "after its punctures are filled and its 3-sphere components discarded".

## C06 — The module docstring of `Suggested.lean` names the wrong missing carriers for Layer 2

Lines 40–42 say the classification of `κ`-solutions needs complete ancient flows, noncollapsing at all scales and "the Hessian of a function, which are not at the pins". In fact all of these are available at the pins:

- Tau Ceti has the Riemannian Hessian (`TauCeti.Manifold.hessian`) and the Riemannian volume (`TauCeti.riemannianVolume`).
- Mathlib has the Riemannian distance (`Manifold.riemannianEDist`, `IsRiemannianManifold`).
- RicciFlow's `IsRicciFlowOn` accepts any time set and any manifold.

What is actually missing is the Bryant soliton itself, and pointed smooth convergence of flows (needed for case 4 and Theorem 3.3). Name those instead.

## C07 — The route for §7.3 item 7 points to a proof that contains no argument

Lines 803–804 derive item 7 "by Theorem 3.30's proof". In Bamler–Kleiner 2019 (arXiv v1, p. 17), that proof is a one-line pointer to Theorem 2.16(b) of Bamler–Kleiner 2017. In the arXiv v1 of Bamler–Kleiner 2017 that the README cites, Theorem 2.16 has items (1)–(5) and states no extinction bound uniform over a compact set of metrics. Either give the route with its inputs, or cite the published numbering if it differs. The route would be: an extinction-time bound for Ricci flows with surgery that is uniform over a compact family of initial metrics, with its locator, then passage to the limit through §5.3.

## N01 — `Suggested.lean` imports another roadmap's module

Line 6 imports `TauCetiRoadmap.RicciFlow.Suggested`, but these files may import only `Mathlib` and individual `TauCeti.*` modules. Restate in this namespace the few definitions used: `SmoothMetric`, `metricSectional` and the metric-family and Ricci-flow predicates. Each is a short body over Tau Ceti's curvature API, which the file already imports.

## N02 — `letI` in a theorem signature

`ricciFlow_tendsto_hyperbolic` installs the chart C^∞ topology with `letI` (line 87). `open scoped TauCeti.MetricCInfty` selects the same topology as a scoped instance, and I checked that the statement elaborates with it.

## N03 — Wording

"The box lemma for `κ`-solutions" (§3.2, line 405) is neither Kleiner–Lott's name for their Lemma 3.3 nor a standard one. Describe the lemma by its content: curves of bounded spacetime length and bounded scalar curvature inside backward parabolic neighbourhoods of `κ`-solutions.

## Questions for the author

- §1.3 (lines 210–212) says the canonical neighbourhood assumption is "an open condition in `x` with the same `ε` after shrinking". What is shrunk? In Definition 5.7 the closeness map is defined exactly on the `ε⁻¹`-ball about the model point. Moving `x` moves the centre of that ball, and the map need not be defined on the new one, so as I read the definition, openness with the same `ε` does not follow. Is a smaller `ε` meant? I found no locator for the claim.
- §5.3, Equivariance (line 584): the isometry group acts "by a continuous action". In which topologies on `Isom(M, g)` and on `𝓜`, and by which route? Presumably the stability theorem applied near a given isometry. Bamler–Kleiner 2017, §6, uses only a finite group, and no locator is given.

## Verified sound

| Statement | Instances tried | Values computed (README / source or Lean) | Result | Change |
|---|---|---|---|---|
| Conv. 3, curvature scale (BK19 Def 3.18, Lemma 3.20) | unit round S³ | R = 6, ρ = 6^{−1/2}; BK22's `(R/3)^{−1/2}` gives 2^{−1/2}, a constant factor √3 | agrees up to constants, as stated | none |
| §1.1 Ricci flow spacetime (BK22 Def 5.1) | shrinking S³; static S³; S³×(0,1/4) | `∂_s(1−4s)g = −4g = −2·Ric` (Ric = 2g); static gives 0 ≠ −4g; t⁻¹(0) = ∂𝓜 = ∅ | Checks true | none |
| §1.1 parabolic neighbourhood (BK19 Def 3.24) | point that dies inside the interval | source keeps `[s,s+b]∩I_y`; README drops the point | differ only off unscathed sets | C02 |
| §1.1 worldlines/maps locators | KL Defs 1.11–1.12; BK22 Defs 6.16–6.18 | "bad" is Def 1.12; time-equivariant is Def 6.16 | wrong item numbers | C01 |
| §1.2 completeness (BK22 Def 5.4, BK17 Def 2.9) | shrinking S³; neckpinch product | S³: ρ→0 forward (vacuous), backward limits in 𝓜₀; neckpinch: far worldline bounded \|Rm\|, no limit at T | 0-complete / not, as stated | none |
| §1.3 κ-solution, CNA (BK22 Defs 5.5, 5.7) | cylinder `(1−2t)g_{S²}+g_ℝ`; flat ℝ³ | R(0) = 2 > 0, sec ≥ 0; flat fails R > 0; ρ(x̄,0) = 1 normalization matches | as stated | question on openness |
| §1.4 singular Ricci flow (BK19 Def 3.15; KL Def 1.6) | S³/Γ `(1−4s)g`; hyperbolic `(1+4s)g` | extinct at 1/4; hyperbolic: Ric = −2g, ∂g = 4g, ρ ≥ ρ(0) > 0 | Checks true | none |
| §1.4 r_initial continuity in C² | flat T³, `g_j = e^{2f_j}g`, `f_j = j^{−5/2}sin(jx₁)` | ‖g_j−g‖_{C²} ≈ j^{−1/2} → 0; sup\|∇Rm\| ≳ j^{1/2}; r_initial(g_j) ≲ j^{−1/6} → 0 vs inj > 0 | false | R01, R02 |
| §1.5 surgery spacetime (BK22 (1.1), remarks after Defs 5.4, 5.7; KL A.9) | scale window | CNA on (10h, r), h ≤ δ²r; cδr-complete with KL's cutoff (Remark A.12) | as stated | none |
| §3.1 controlled compactness (KL Def 2.1, Thm 2.5, Def 2.19, Thm 2.20) | ψ = d(⋆,·); disconnected sublevel set | Example 2.3 recovers Hamilton; domains are r-balls in ψ⁻¹[0,A), limit connected | domain claim overstated | C03 |
| §3.2 surgery estimates (KL Lemma 3.1, 3.3, Props 3.5, 3.11) | parameters | Q = \|R\| + r(t)⁻² for t ∈ (1/100, T]; V_{≥R} ≤ (ε₁(R)+ε₂(δ(0)))V(0) | as stated | N03 (name) |
| §4.1 extinction under R ≥ a | ODE `R' ≥ (2/3)R²`; unit S³ (a = 6) | R ≥ a/(1−2at/3), blow-up 3/(2a) = 1/4 = actual extinction; KL (5.6) n = 3 gives −C/(1+(2/3)Ct) | formulas true | R04 (Needs) |
| §4.3 local structure (KL 5.23–5.39; BK19 3.27–3.32) | scaling law; proofs | r_can(ar₀, a²T) = a·r_can(r₀,T) (3.27(d)); proofs of 3.27, 3.28, 3.31 invoke BK22 Thm 1.3 | needs §5.3 | R04 |
| §5.1 harmonic map heat flow (BK22 §6.5, App. A) | χ: M′→M | source h = (χ⁻¹)*g′ − g (Lemma A.19); README `(χ⁻¹)* g − g′` ill-typed | formula swapped | R03 |
| §5.2 comparison construction (BK22 §§7–13) | locators | Defs 7.1, 7.2, 7.4, 7.5; Props 9.1, 9.3, 10.1, 10.3, 11.1, 12.1, 12.3, 12.22; Thms 9.8, 13.1; Lemma 13.2 present | as cited | none |
| §5.3 uniqueness, stability (BK22 Thms 1.3, 1.5, 1.7, Cors 1.4, 1.6) | round λ²g_{S³} | flow (λ²−4s)g, extinct λ²/4 (1/4 at λ = 1); hypotheses (0,T)-complete, CNA at (0,r) match | as stated | question on continuity |
| §6.1 continuous families (BK19 Defs 4.4–4.19, Lemmas 4.6–4.22, Cor 4.24) | locators | all present; "remark before" Cor 4.24 is Remark 4.23 (laminations) | locator slip | C01 |
| §6.2 families of flows (BK19 Thms 4.1–4.3) | λ(s)²g_{S³} | extinction λ(s)²/4 continuous; union open in the product family (Remark 4.9) | Check true | none |
| §7.1 hyperbolic stability (Bamler 2010 Thm 1.1) | exact hyperbolic, n = 3, t = 10; genus-2 surface | g(t) = (1+4t)ḡ, (4t)⁻¹g(t) = 1.025ḡ → ḡ; normalized flow static; Teichmüller metrics do not converge to ḡ | as stated | none |
| §7.1 almost flat (BK23 Thm 2.8, Lemma 2.9) | flat Tⁿ; unit S³ | flat: 0-almost flat, static; S³: \|sec\|·diam² = π² ≈ 9.87 | as stated | none |
| §7.2 surgery long time (Per03a §6.1; Per03b Thm 1.1; Bam18 Thms 1.1, 1.4; KL10 Thm 1.3) | S²×S¹ product | R = 2, bound 3/(2·2) = 3/4 ≥ S² lifetime 1/2 | Check true | none |
| §7.3 structure (BK17 Thm 2.16; BK23 Thm 2.6; BK19 Thm 3.30) | S³; Heisenberg nilmanifold | S³: ω = 0, fill empty; nilmanifold is a torus bundle, so Haken and excluded; BK23 2.6(4) proved only for non-Haken | as stated | C07 (route) |
| Overview, long-time headline | infinitely many punctured S³ components | BK17 2.16(2) allows them; the filled slice without discarding is not compact or aspherical | overstated | C05 |
| Lean `ricciFlow_tendsto_hyperbolic` | M = ∅; n = 3; sign | ∅: singleton metric space, true; factor (4·max t 1)⁻¹; curvature tensor (−1) gives sec = −1 | matches README §7.1, Bamler Thm 1.1 | N02 (form) |
| Lean `ricciFlow_almostFlat_stable` | n = 0, 1; `simp` probe | n = 1: no independent pairs, Ric = 0, static; `simp` makes no progress | matches BK23 Thm 2.8 | none |
| Lean `IsAlmostFlat`, `metricDiam` | flat torus; unit S³; disconnected M | 0; π²; diam = ⊤ excluded; \|sec\| vs \|Rm\| differ by a factor depending only on n, so the two forms are equivalent | determine the object | none |

- Source locators checked against the text: about 170, in 13 arXiv sources (KL I, KL II, BK17, BK19, BK22, BK23, Bamler 2010, Bamler 2018, Perelman 2003a/b, Colding–Minicozzi, KL 2008, KL 2014).
- Library declarations opened at the pins: 12. In Tau Ceti: `chartCkTopology`, `rescaleHomeomorph`, `pullbackMetricHomeomorph`, `ContMDiffRiemannianMetric.IsConstantCurvatureTensor`, `TauCeti.Diff`, `TauCeti.Manifold.hessian`, `TauCeti.riemannianVolume`, `HasGeometricStructure`, `Orientable`, `lieDerivForm`. In Mathlib: `Manifold.riemannianEDist`, `IsRiemannianManifold`.
- Cross-roadmap citations resolved on main: Poincare3D §§1.3, 2.1–2.4, 3.2, 3.3, 4.1, 4.2, 5.1, 5.2, 6.1, 6.2, 7.1, 7.2, Layers 8–11, §12.1; RicciFlow Conventions, §§1.1–1.4, 2.4, 3.1–3.3, Layer 4, §7.1; RiemannianGeometry R1, R4 items 6–7 (item 6 lacks the continuity in the metric, see R02); GeometricTopology §§1.4, 8.2, 8.3, 8.6; DifferentialGeometry Layers 3 and 5. The open RicciFlow revisions leave `SmoothMetric`, `metricSectional` and `IsRicciFlowOn` unchanged.
- Elaboration: `lake env lean` on `Suggested.lean` gives `sorry` warnings only. I ran `#check @` for every declaration; the elaborated types match the README and no binder is lost.
- Automatic checks: two hits, both real and both about form (another roadmap's module imported; `letI` in a signature). They are N01 and N02.
- Dependency check output: `depcheck: 45 roadmaps, 193 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Downstream use: existence and uniqueness of the singular Ricci flow of a closed orientable (M, g), 8 clauses: manifold → Conventions 1 with `TauCeti.Orientable`; spacetime → §1.1 (Poincare3D §3.2); completeness → §1.2; κ-solution, CNA → §1.3 (Poincare3D §4.1); singular Ricci flow → §1.4; isometry → §1.1; existence → §3.3 (Poincare3D §7.2); uniqueness → §5.3 (§§5.1–5.2).
- Downstream use: Bamler–Kleiner 2019, Theorems 4.1–4.2 (consumer Layer 6.2), 6 clauses: family of manifolds → §6.1 (`TauCeti.Diff`); family of spacetimes → §6.1; singular flows → §1.4; isometry of families → §6.1; existence → §6.2 ← §5.3 stability ← §4.3 Lemma 3.27, whose route needs §5.3 uniqueness (R04).
- Downstream use: uniform extinction over a compact set K ⊆ Met(M) (§7.3 item 7), 5 clauses: M → GeometricTopology §1.4 and RiemannianGeometry R4 item 7; K → Tau Ceti `chartCInftyTopology` with Mathlib `IsCompact`; flow and isometric initial slice → §§1.1, 1.4; extinction → §1.4; T_ext → §7.3 item 7 (route, C07). In Lean none of the three is statable: there is no Lie derivative of a metric on a distribution at the pins (only `lieDerivForm` for forms on normed spaces), as the docstring says.

Overlap check: read DiffeomorphismGroupsOfThreeManifolds (open), Poincare3D (main and its open revisions), RicciFlow (main and its open revisions) and RiemannianGeometry. Shared objects and their owners:
- the spacetime carrier: Poincare3D §3.2, cited;
- ancient κ-solutions and their pointed compactness: Poincare3D §§4.1–4.2, cited;
- closed-manifold Ricci flow and the DeTurck gauge: RicciFlow, cited;
- singular Ricci flows and their families: this roadmap, cited by DiffeomorphismGroupsOfThreeManifolds Layer 6.

Source independence: 24 passages compared with 11 sources, none copied. The longest shared run is 12 words, the forced phrase "connected sum of spherical space forms and copies of S² × S¹". The largest share of locators is Kleiner–Lott I, about 27 of 111 source citations. Compared with Kleiner–Lott I's contents, §§3.1–3.3 and 4.1–4.3 follow its §§2–5.3 in order; the *Needs:* lines of §§3.3 and 4.2–4.4 force that order, and Layers 2, 4 and 5 mix other sources. Result: independent.

Research link: Layers 3, 5 and 6 are Kleiner–Lott's existence theorem (2017), Bamler–Kleiner's uniqueness and stability (2022) and their families theorem (2019). These are the inputs of Bamler–Kleiner's generalized Smale conjecture papers (2017, 2023) and their PSC-contractibility paper (2019). Basis: the README overview, Bamler–Kleiner 2019 §1 and Bamler–Kleiner 2023 §2.

## Not verifiable

- Ye 1993 (Trans. AMS): not fetched, and the README gives it no locator. I checked the closed case against Bamler 2010, Theorem 1.1.
- Layer 2's sources (Brendle 2013, 2019, 2020; Bamler–Kleiner's rotational-symmetry paper; Bryant's notes): outside the sample, not fetched.
- Journal numbering of the cited papers: I read only the arXiv versions, whose numbering the README cites.

## Source issues

- **Misprint** in Bamler–Kleiner 2022 (arXiv:1709.04122v2) at Definition 5.6, p. 28: the source bounds the closeness norm by δ, a symbol that is not a parameter of the definition; it should be ε, as in Bamler–Kleiner 2017, Definition 2.5; affects nothing.
- **Gap** in Bamler–Kleiner 2023 (arXiv:2108.03302v2) at Theorem 2.6(4), p. 5: the source states the assertion for every compact X modelled on Nil, but proves it only for non-Haken X (Lemma 2.7 needs that); it should assume non-Haken or prove the Haken case; affects nothing (the roadmap assumes non-Haken).
- **Gap** in Bamler–Kleiner 2019 (arXiv:1909.08710v1) at Theorem 3.30, p. 17: the source's proof only points to Theorem 2.16(b) of its reference BK17a, and in BK17a's arXiv v1 Theorem 2.16 has items (1)–(5) and no uniform extinction statement; it should give or cite the argument; affects a stated result (§7.3 item 7).
- **Misprint** in Bamler–Kleiner 2019 after Definition 3.26, p. 16: the source asserts continuity of "r_injrad", which is not a defined quantity; it should be r_initial; affects nothing.
- **Misprint** in Bamler–Kleiner 2019 at the proof of Theorem 4.1 (§4.3), p. 26: the source cites Theorem 3.3 (compactness of κ-solutions) for the existence of singular Ricci flows; it should be Theorem 3.16; affects nothing.

## For the human reviewers

- The existence and asymptotics of the Bryant soliton (§2.2) are cited to R. Bryant's 2005 notes on the author's web page, which are unpublished. I did not fetch them, because Layer 2 was outside the sample.
