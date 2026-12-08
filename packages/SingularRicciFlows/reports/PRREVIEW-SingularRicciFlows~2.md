# Review of SingularRicciFlows (pull request #4719 at 86736b8)

**Verdict:** needs changes

**Summary.** The four findings of the previous review are repaired: the initial condition scale is now C³-continuous, Ehrlich's theorem supplies the continuity of the injectivity radius, the Ricci–DeTurck perturbation is written the right way round, and Layer 4 no longer depends on Layer 5. One finding remains and blocks acceptance: the extinction bound that is uniform over a compact set of metrics (§7.2 item 2, used by §7.3 items 3 and 7) has, for reducible manifolds, neither a proof in the cited sources nor a route in the roadmap, and the roadmap says so itself. There are also two small corrections and three format notes, none blocking, and one fact about an unpublished source for the human reviewers.

## R01 (P2) — The uniform extinction bound has no proof route for reducible manifolds, which is the case §7.3 item 7 is about

§7.3 item 7 (Bamler–Kleiner 2019, Theorem 3.30) is stated for a connected sum of spherical space forms and copies of `S² × S¹`, and the consumer roadmap takes it in that generality. Its route (lines 857–861) is "the uniform form of §7.2 item 2, passed to the limit". That uniform form (lines 783–789) ends: "This form has no published proof located … For reducible `M` it is a target without a route here." Every manifold in item 7 other than a single spherical space form is reducible (`S² × S¹` is prime but not irreducible), so an implementer of item 7 has nothing to implement from. The clause of §7.3 item 3 that the time depends "only on upper bounds for the curvature and volume and a lower bound for the injectivity radius" has the same problem: its route cites §7.2 items 2–3, and neither states such a dependence when `M` has aspherical factors.

The sources do not close the gap. The proof of Theorem 3.30 in Bamler–Kleiner 2019 is a pointer to "Theorem 2.16(b)" of Bamler–Kleiner 2017, whose arXiv v1 has items (1)–(5) and no such statement. The proof of Theorem 2.16(3) there asserts the uniform time for Ricci flows with surgery by a citation of Colding–Minicozzi and Perelman, with no argument; Perelman 2003b, Lemma 1.2, is the irreducible case only.

Smallest change: give the reducible case a route with named inputs, and drop the two sentences about what was or was not located. A candidate, which I did not check at its locator: Morgan–Tian, Theorem 18.1 treats fundamental groups that are free products of finite and infinite cyclic groups in two stages, first the least area of a homotopically nontrivial 2-sphere (Lemmas 18.10–18.11, already Poincare3D §9.5, with `A′ ≤ −4π − (ρ/2)A`), then the width (Proposition 18.18, Poincare3D §11.2, which states its extinction bound "in terms of the normalized initial width" for simply connected data). Both initial quantities and `R_min` are bounded over a compact `K ⊆ Met(M)` by the bilipschitz argument the README already gives for irreducible `M`. If that route is taken, say which part extends Poincare3D §11.2 beyond simply connected data and is owned here. Then either derive item 3's dependence on the three bounds from it, or state item 3 with the dependence the route actually gives.

## C01 — §4.2 states Kleiner–Lott's Proposition 5.11 with two of its four hypotheses

The volume identity (lines 502–505) is asserted "for spacetimes whose quasiparabolic metric is complete along worldlines and whose bad worldlines form null sets in each slice". Proposition 5.11 also assumes (c) finite initial volume and (d) scalar curvature proper and bounded below on each `𝓜_{≤T}` with `R ≥ −C` initially. Without (c) the identity is not meaningful: the product spacetime of the Bryant soliton of §2.2 satisfies both stated hypotheses and has `V ≡ ∞` and `∫ R = ∞`. Add (c) and (d), or state the bullet for singular Ricci flows in Kleiner and Lott's form, where both hold.

## C02 — The quantitative step of §7.1 divides by `K₀`

Lines 749–751 restate Bamler–Kleiner 2023, Lemma 2.9, with times `A K₀⁻¹`, `K₀ = sup |Rm_{g₀}|`. The lemma assumes `K₀ > 0`; the README does not, and its own Check (flat tori) is the case `K₀ = 0`. Add "when `K₀ > 0`".

## N01 — `metricScalar` is declared in `Suggested.lean` and used by neither theorem

Only `metricRicci` (through `IsRicciFlowOn`) and `metricSectional` (through `IsAlmostFlat`) are needed to state the two headlines; the scalar curvature could go.

## N02 — The reference list does not match the citations

Kleiner–Lott Definition 1.12, Bamler–Kleiner 2022 Definitions 6.9 and 6.16, and Bamler–Kleiner 2019 Remarks 4.8 and 4.17 are cited in the layers but absent from the lists of cited items; Bamler–Kleiner 2022 Definition 6.1 and Lemma 6.3 are listed and cited nowhere.

## N03 — §6.2 switches from `t` to `T`

The properness bullet (lines 712–714) quantifies over `t ≥ 0` and then writes `{ρ ≥ r, t ≤ T}`; Theorem 4.3 has `{ρ ≥ r, 𝔱 ≤ t}`.

## Verified sound

Earlier findings at this head: R01 repaired ("continuous on `Met(M)` in the `C³` topology, hence in the `C^∞` topology", with a negative-control Check whose orders `j^{−1/2}`, `j^{1/2}` I recomputed). R02 repaired (target added; Ehrlich §8 Theorem and §7 Theorem 2 read: both in the C² topology, `M` compact). R03 repaired (`h = (χ⁻¹)* g′ − g`, matching BK22 §6.5). R04 repaired (Layer 4 restricted to Kleiner–Lott's form; §5.3 gains "Every singular Ricci flow is a Kleiner–Lott flow"; §5.2 no longer needs §4.3; no cycle). C01 repaired in the text (see N02). C02–C06 repaired. C07 not repaired: the route is now stated to be missing (R01). N01–N03 repaired. Both questions are settled by removal of the two claims.

| Statement | Instances tried | Values computed (README / source or Lean) | Result | Change |
|---|---|---|---|---|
| §1.2 curvature scale, completeness (BK19 Def 3.18, Lemma 3.20; BK22 Def 5.4) | shrinking S³; deleted worldline segment | S³: ρ→0 forward, so forward worldlines unconstrained, backward ones end in 𝓜₀; deleted segment: bounded-curvature slice path, no limit | 0-complete / not, as stated | none |
| §1.3 κ-solutions, CNA (BK22 Defs 5.5, 5.7) | cylinder R = 1; flat point | cylinder: sec ≥ 0, R > 0, ρ = R^{−1/2} = 1, λ = 1; flat: ρ = ∞ outside every (r₁, r₂) | Checks true; five clauses match | none |
| §1.4 singular Ricci flow (BK19 Def 3.15; KL Def 1.6) | S³/Γ `(1−4s)g`; hyperbolic `(1+4s)g` | Ric = 2g gives ∂g = −4g; Ric = −2g gives +4g; extinct at 1/4; ρ bounded below | Checks true | none |
| §1.4 r_initial (BK19 Def 3.26; Ehrlich §§7–8) | flat T³, `f_j = j^{−5/2} sin(jx₁)` | f″ ≈ j^{−1/2} → 0, f‴ ≈ j^{1/2} → ∞; r_initial ≤ j^{−1/6} → 0 vs inj > 0 | C³ needed, C² fails, as stated | none |
| §2.3 classification (BK19 Thms 3.2, 3.3) | RP²×ℝ; S³/Γ, \|Γ\|→∞ | four cases and "κ₀ in (a)–(c)" match; RP²×ℝ nonorientable; vol/r³ → 0 with \|Γ\| | as stated | none |
| §3.3 convergence, existence (KL Thms 1.1, 1.3, 4.1, Cor 1.7, Prop 5.39) | round S³ | (1)–(4), (a)–(c) match clause for clause; S³ limit extinct at 1/4 | as stated | none |
| §4.1 maximum principle (KL Lemmas 5.1, 5.5) | n = 3; R ≥ a; unit S³ | −C/(1+(2/3)Ct); φ′ = −(2/3)φ², φ = −a/(1−2at/3); a = 6 gives 3/(2a) = 1/4, the true extinction time | true; constant comparison N − R gives extinction after 3/(2a) | none |
| §4.2 volume (KL Lemma 5.7, Prop 5.11; KL II Thms 1.1, 1.2) | Bryant soliton product; hyperbolic cusp flow | Bryant: (a),(b) hold, V = ∞; cusp: V = (1+4t)^{3/2}V₀, V′ = −R·V with R = −6/(1+4t) | identity needs (c),(d) | C01 |
| §4.3 local structure (KL 5.23–5.39; BK19 3.27–3.32) | ρ ≥ r | ρ ≥ r gives R ≤ r^{−2}, closed in a compact set; r_can(ar₀, a²T) = a·r_can; 3.32 hypothesis ρ(x(t′)) ≤ ρ(x) | as stated for Kleiner–Lott's form | none |
| §4.4 worldlines, singular times (KL Thms 1.13, 7.1, Cor 7.11; KL II Thms 1.4, 6.3) | — | N(T, vol 𝓜₀); Minkowski dimension ≤ 1/2, so the complement is dense | as stated | none |
| §5.1 harmonic map heat flow (BK22 Def 6.11, (6.13)–(6.15), Defs 6.16–6.21, App. A) | χ : M′ → M | h = g* − g with g* = (χ⁻¹)*g′, a tensor on M | as stated | none |
| §5.3 uniqueness, stability (BK22 Thms 1.3, 1.5, 1.7, Cors 1.4, 1.6) | round λ²g_{S³}; surgery spacetime | (0,T)-complete, CNA at (0, r); \|Rm\| ≥ ε^{−2} off U; flow (λ²−4s)g; surgery spacetime not 0-complete | as stated | none |
| §6.1 families (BK19 Defs 4.4–4.19, Lemmas 4.6, 4.12, 4.22, Cor 4.24, Remarks 4.8, 4.17) | — | Lemma 4.12: isomorphism iff homeomorphism on base and fibrewise diffeomorphisms; X connected in 4.24 | as stated | none |
| §6.2 families of flows (BK19 Thms 4.1–4.3) | λ(s)²g_{S³} | extinction λ(s)²/4 continuous in s; 4.3 has {ρ ≥ r, 𝔱 ≤ t} | as stated | N03 |
| §7.1 hyperbolic stability (Bamler 2010 Thm 1.1; BK17 §6 (i)–(iii)) | exact hyperbolic, n = 3; genus ≥ 2 surface | g(t) = (1+4t)ḡ, (4t)⁻¹g(t) = (1+1/(4t))ḡ → ḡ; surfaces: other hyperbolic metrics static | as stated | none |
| §7.1 almost flat (BK23 Thm 2.8, Lemma 2.9) | flat torus; K₀ = 0 | flat: 0-almost flat, static; A·K₀⁻¹ undefined at K₀ = 0, source assumes K₀ > 0 | hypothesis missing | C02 |
| §7.2 item 2, uniform form (Perelman 2003b Thm 1.1, Lemma 1.2) | S²×S¹; connected sums | Lemma 1.2: A′ ≤ −2π − ½R_min·A, irreducible M only; S²×S¹ reducible | no route for reducible M | R01 |
| §7.3 structure (BK17 Thm 2.16; BK23 Thm 2.6, Lemma 2.7; BK19 Thm 3.30) | S³; Heisenberg nilmanifold; S²×S¹ | ω = 0, fill empty; torus bundle, so Haken; proof of 3.30 is a pointer, 2.16 has items (1)–(5) only | items 1–6 as sourced; item 7 and item 3's dependence unsupported | R01 |
| Lean `ricciFlow_tendsto_hyperbolic` | M = ∅; disconnected M; n = 3; `simp` | ∅: one metric, true; factor (4·max t 1)⁻¹; `simp` leaves the goal | matches §7.1 and Bamler Thm 1.1 | none |
| Lean `ricciFlow_almostFlat_stable` | n = 0, 1, 2; `infer_instance` | point; circle (no independent pairs, static); n = 2: Gauss–Bonnet forces χ = 0; probe fails | matches BK23 Thm 2.8 | none |
| Lean `IsAlmostFlat`, `metricDiam` | flat torus; unit S³; disconnected | 0; π² ≈ 9.87; diameter ⊤ excluded | determine the object | none |

- Source locators checked against the text this round: about 95, in 13 sources (Kleiner–Lott I and II, Bamler–Kleiner 2017, 2019, 2022, 2023 and the rotational symmetry paper, Brendle 2019 and 2020, Bamler 2010 and 2018, Perelman 2003b, Ehrlich 1974).
- Library declarations opened at the pins: 9 (`Diff`, `pullbackMetricHomeomorph`, `chartCkTopology`, `chartC2Topology`, `chartCInftyTopology`, `rescaleHomeomorph`, `IsConstantCurvatureTensor`, `Orientable`, `HasGeometricStructure`); no Ricci flow spacetime, Bryant soliton or Lie derivative of a metric on a distribution at the pins, as the module docstring says.
- Cross-roadmap citations resolved on main: Poincare3D §§1.3, 2.2–2.4, 3.2, 3.3, 4.1, 4.2 (with its Check on quotient orders), 5.1, 5.2, 6.1, 6.2, 7.1, 7.2, 8.1, 9.5, 11.2, 12.1; RicciFlow §§1.4, 2.4, 3.1, 7.1 and its six definitions, which `Suggested.lean` restates with identical bodies; RiemannianGeometry R4 item 6; GeometricTopology §§1.4, 8.2, 8.3, 8.6; DifferentialGeometry Layers 3 and 5.
- Elaboration: `sorry` the only warnings (two). `#check @` on the theorems and on `IsAlmostFlat`, `metricDiam`, `IsRicciFlowOn`: the theorems keep `[I.Boundaryless]`, `[CompactSpace M]` and the dimension hypothesis; the definitions drop only instances their types do not mention, as the same definitions do in RicciFlow. One-tactic probes (`simp`, `infer_instance`) close neither theorem.
- Automatic checks: all passed. Dependency check: `depcheck: 45 roadmaps, 193 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Pull-request text: title and description agree with the head (a new roadmap, suppliers Poincare3D and RicciFlow, consumer DiffeomorphismGroupsOfThreeManifolds); no correction.
- Downstream use: existence and uniqueness of the singular Ricci flow of a closed orientable (M, g), 8 clauses: manifold → Conventions 1; spacetime → §1.1 (Poincare3D §3.2); completeness → §1.2; κ-solution, CNA → §1.3 (Poincare3D §4.1); singular Ricci flow → §1.4; isometry → §1.1; existence → §3.3 with §4.3; uniqueness → §5.3.
- Downstream use: continuous family of singular Ricci flows (BK19 Thms 4.1–4.2), 5 clauses: family of manifolds and metrics → §6.1 (`TauCeti.Diff`); family of spacetimes → §6.1; fibres singular flows → §1.4; existence → §6.2 ← §5.3 stability ← Layer 4 through §5.3's identification; uniqueness → §6.2. Uniform extinction over compact K (§7.3 item 7), 5 clauses: M → GeometricTopology §1.4; K → `chartCInftyTopology`; flow → §§1.1, 1.4; extinct → §1.4; T_ext → no provider for reducible M (R01). None is statable in Lean at the pins (no spacetime carrier).

Overlap check: read DiffeomorphismGroupsOfThreeManifolds (open), Poincare3D (main), RicciFlow (main), RiemannianGeometry (main). The spacetime carrier, ancient κ-solutions with pointed compactness, surgery flows and simply connected extinction: Poincare3D, cited. Closed-manifold Ricci flow and the DeTurck gauge: RicciFlow, cited. Injectivity radius for a fixed metric: RiemannianGeometry R4, cited; its continuity in the metric: here. Singular Ricci flows, κ-solution classification, Bryant soliton, families: here, cited by DiffeomorphismGroupsOfThreeManifolds Layer 6. No object with two owners.

Source independence: 22 passages compared with 9 sources, none copied; the closest are theorem statements restated in condensed form (§7.3 items 1–3 against Bamler–Kleiner 2017, Theorem 2.16), which the mathematics forces. Largest share Bamler–Kleiner 2019, 27 of about 120 source citations; contents compared with Bamler–Kleiner 2019: its §3 runs κ-solutions, definition, existence and uniqueness, scale, properties, against Layers 1–5 here in a different order and with other sources; only Layer 6 corresponds to its §4: independent.

Research link: Layers 3, 5 and 6 are Kleiner–Lott's existence theorem (2017), Bamler–Kleiner's uniqueness and stability theorems (2022) and their families theorem (2019), the inputs of Bamler–Kleiner's generalized Smale conjecture papers (2017, 2023) and their contractibility paper (2019). Basis: the README overview and Bamler–Kleiner 2019 §§1, 3 and 2023 §2.

## Not verifiable

- Ye 1993 (Trans. AMS): not fetched; the README gives it no locator and the closed case was checked against Bamler 2010, Theorem 1.1, which attributes it to Ye.
- Morgan–Tian, Chapter 18: not opened; it appears in R01 only as a candidate route, marked as unchecked.
- Bryant's notes, Brendle 2013, Kleiner–Lott 2008 and 2014, Colding–Minicozzi 2005, Perelman 2003a: outside the sample, statements not compared.
- Journal numbering of the cited papers: only the arXiv versions the README cites were read.

## Source issues

- **Gap** in Bamler–Kleiner 2019 (arXiv:1909.08710v1) at Theorem 3.30, printed page 17: the source proves the uniform extinction bound by pointing to Theorem 2.16(b) of its reference BK17a, which has no such item in arXiv v1; it should give or cite the argument; affects a stated result.
- **Gap** in Bamler–Kleiner 2017 (arXiv:1712.06197v1) at the proof of Theorem 2.16(3), printed page 14: the source asserts a time, uniform over surgery flows from the given initial data, after which components are aspherical or spheres, citing two papers without argument; it should derive the uniformity; affects a stated result.
- **Gap** in Bamler–Kleiner 2023 (arXiv:2108.03302v2) at Theorem 2.6(4), printed page 5: the source states the assertion for every compact manifold modelled on Nil but argues only the non-Haken case, where Lemma 2.7 applies; it should assume non-Haken or treat the Haken case; affects nothing.
- **Misprint** in Bamler–Kleiner 2022 (arXiv:1709.04122v2) at Definition 5.6, printed page 28: the source bounds the closeness norm by δ, which is not a parameter of the definition; it should be ε; affects nothing.
- **Misprint** in Bamler–Kleiner 2019 (arXiv:1909.08710v1) after Definition 3.26, printed page 16: the source asserts continuity of a quantity named with the subscript "injrad" that is not defined; it should be the initial condition scale; affects nothing.

## For the human reviewers

- The existence and asymptotics of the Bryant soliton (§2.2) rest on R. Bryant's 2005 notes on the author's web page, which are unpublished; the properties used are also in Bamler–Kleiner 2022, Appendix B (Lemma B.1).
- §7.2 item 2 and §7.3 item 7 include a statement whose route the README calls "the roadmap's own" because the cited papers give no proof (R01); whether the roadmap may carry such a statement is a scope decision.
