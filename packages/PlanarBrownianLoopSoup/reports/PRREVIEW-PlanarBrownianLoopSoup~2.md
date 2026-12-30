# Review of PlanarBrownianLoopSoup (pull request #10361 at 56811ec)
**Verdict:** accepted

**Summary.** Accepted: no blocking findings. The every-endpoint transport theorem now includes equal endpoints and arbitrary open sets, and the localized continuity argument supplies the missing step. There are no small corrections and one format note; the unpublished status of the supplementary notes is recorded for human reviewers.

## N01 — The README still uses TeX delimiters and commands throughout.

In `TauCetiRoadmap/PlanarBrownianLoopSoup/README.md`, beginning at line 3, use Unicode mathematics or code spans and indented displays, as the house style requests. This is the previous N01, unchanged and nonblocking.

## Verified sound

Previous review, checked against this head before the full pass:

| earlier remark | head passage | disposition |
|---|---|---|
| R01 | README lines 311–316: “every” interior pair, “including” equal endpoints; lines 384–390 exhaust arbitrary opens. `Suggested.lean` lines 348–350 carries exactly that generality. | repaired |
| C01 | README line 226: “For every open”; `mass_large`, line 299, has no boundedness hypothesis. | repaired |
| C02 | `Suggested.lean` lines 99, 386 and 393 explicitly label the three statements “Check”; the supplied proofs elaborate. | repaired |
| C03 | README lines 96–100 specifies duration, trace and occupation on every representative; Lean lines 122, 132 and 144 states the identities. | repaired |
| C04 | README lines 501–505: StochasticCalculus owns “the fixed-horizon Brownian bridge process”; this roadmap owns the weighted timed-arc measures. | repaired |
| C05 | Lean lines 16–23 identifies the headlines and says other signatures describe “interfaces and intermediate results of one proof”. | repaired as requested |
| N01 | README lines 3–24 retains TeX delimiters. | not repaired; N01 above |
| N02 | Lean lines 14–23 identifies the pinned libraries and headlines; every named declaration has a mathematical docstring. | repaired |
| N03 | README lines 116, 428 and 472–475 adds the clock and soup locators; lines 569–572 gives the journal and explicit arXiv version. | repaired |
| N04 | README lines 102, 149, 246, 461–468 and 488–491 names the inputs with namespaces. | repaired |

The computations below cover the ten sampled sections, the nine headlines named in the Lean docstring, all 71 named declarations, and the additional prose assertions. A successful instance is evidence for the stated normalization or interface, not a claim that the admitted theorem has been proved.

| statement | instances tried | left / constructed value | right / required value | result; change |
|---|---|---|---|---|
| 1.1 `Arc` | constant path, T=2; T=0 | (2,p); (0,p) | first admissible; second excluded by positivity | agrees; none |
| `path` | continuous constant 3; discontinuous step | constant 3; zero default | 3; 0 | agrees; none |
| `atTime` | p(u)=u, T=2; s=−1,1,3 | 0, 1/2, 1 | clipped physical evaluations | agrees; none |
| `stays` | constant zero; D=∅ or unit disk | false; true | {0}⊆D | agrees; none |
| `join` | p:0→1 in time 1; q:1→2 in time 1 | duration 2, value 2u | physical straight path 0→2 | agrees; none |
| join associativity, trace and measurability | append 2→3 in time 1 | either grouping: duration 3, path 3u | trace [0,3]; matching values at joins | agrees; none |
| `Root` | constant zero at T=1; open segment | admitted; rejected | positive and equal endpoints | agrees; none |
| `root` | valid constant T=2; invalid T=0 | original root; constant zero T=1 | specified default | agrees; none |
| `shift` | unit circle, u=1/4 | value i at v=0; 1 at v=3/4 | rotation by i with periodic endpoint | agrees; none |
| `orbit` | constant T=1; constant T=2 | singleton orbits, distinct | duration retained | agrees; none |
| `Loop` | forward/reverse unit circle | at v=1/4: i versus −i after matching initial point | distinct oriented orbits | agrees; none |
| `unroot` | r and shift(r,1/4) | equal orbit sets | same loop | agrees; none |
| final σ-algebra | constants at zero, variable T | {T<1} has Borel preimage | measurable duration event | agrees; none |
| membership σ-algebra Check | same constant family | each membership test selects ≤1 duration | countable–cocountable, excluding {T<1} | distinguishes wrong model; none |
| `rep` | two choices in one orbit | chosen roots differ by a shift | same duration, trace and occupations | choice harmless; none |
| `duration` | constant loop, T=2 | 2 | stored duration 2 | agrees; none |
| `trace` | unit circle; constant zero | circle; {0} | images of rooted paths | agrees; none |
| `compactTrace` | same examples | nonempty compact circle; singleton | underlying trace sets | agrees; none |
| `coe_compactTrace` | arbitrary l | trace(l) by unfolding | trace(l) | proved sanity check; none |
| `inside` | circle, B(1,1/2) | false although intersection nonempty | containment, not hitting | agrees; none |
| `occupation` | T=2, g=3; g=0 or ∞ | 6; 0 or ∞ | physical-time integrals | agrees; none |
| `shift_eval` | u=0,1; v=1 | duration T, endpoint p(0)=p(1) | stated fractional-part evaluation | agrees; none |
| `unroot_eq_iff` | shift by 1/4; forward/reverse circle | true; false | shift exists; no matching shift | both directions tested; none |
| `duration_unroot` | T=2 | 2 | 2 | existing proof elaborates; none |
| `trace_unroot` | circle shifted by 1/4 | unit circle | range of original path | existing proof elaborates; none |
| `occupation_unroot` | T=2, g=3 | 6 | 2∫₀¹3du=6 | agrees; none |
| `loop_standardBorel` | selector construction step k | d(qₖ,orbit)<2⁻ᵏ; successive distance <3·2⁻ᵏ | summable increments; distance to closed orbit tends to 0 | route valid; none |
| `exists_section` | same orbit represented twice | identical first eligible dense points at every step | identical limit in that orbit | measurable descent valid; none |
| `loop_observables` | constant family T; circle family radius r≥0 | duration T, diameter 2r, occupation 3T | Borel functions; containment is open on roots | agrees; none |
| 1.2 `clock` | φ(z)=2z, T=3 | C(u)=12u | integral 3∫₀ᵘ4dv | agrees; none |
| `sendArc` | same dilation; inadmissible arc | duration 12, path 2p(v); unchanged invalid arc | inverse C(v·12)=v; identity extension | agrees; none |
| `sendLoop` | same dilation, shifted circle | image circle radius 2, duration 12 | shift fraction unchanged | agrees; none |
| `clock_spec` | dilation; constant φ excluded | C(1)=12>0; constant map would give 0 | strict increase and image evaluation | hypothesis essential; none |
| `continuousOn_sendArc` | positive densities 1±δ, δ<1 | C/S between (1−δ)/(1+δ) and (1+δ)/(1−δ) times u | normalized clocks and inverses tend uniformly to identity | route valid; none |
| `transport_measurable` | D=∅; shifted valid circle | identity; same image orbit | measurable identity; descent independent of representative | agrees; none |
| `transport_join` | two unit-time segments, φ(z)=2z | joined duration 8 | image durations 4+4 | paths agree in physical time; none |
| `transport_occupation` | T=3, φ(z)=2z, g=1 | image occupation 12 | source occupation of 4 equals 12 | agrees; none |
| transport composition/inverse/restriction | dilation 2 followed by 3, then inverse | time factors 4·9=36; inverse gives 1 | dilation 6; original path restored | agrees; none |
| 2.1 `Noise` | two independent real bridges | midpoint variances 1/4,1/4; covariance 0 | planar independent coordinates | agrees; none |
| `noiseLaw` | whole space | 1·1=1 | probability mass 1 | agrees; none |
| `bridge` | physical times s,s′≤t | mean x+(s/t)(y−x); covariance min(s,s′)−ss′/t | scaled bridge with prescribed endpoints | agrees; none |
| `heat` | x=y,t=1; t=0 | 1/(2π); totalized value 0 | planar heat density; zero time excluded | agrees; none |
| `weighted` | whole arc space, t>0 | pₜ(x,y)·1 | free transition density | agrees; none |
| `Q` | D=ℂ,x=y,duration [a,b] | ∫ₐᵇdt/(2πt)=log(b/a)/(2π) | finite localized diagonal mass | agrees; none |
| `wienerPair` | coordinate increments over time t | variance t each; cross covariance 0 | generator Δ/2 | agrees; none |
| `segment` | w₁(s)=s,w₂(s)=0,t=2 | path x+2u | physical segment ending at x+2 | agrees; none |
| `bridge_endpoints` | u=0,1 | x+0; x+(y−x) | x; y, almost surely | agrees; none |
| `bridge_split` | s=t=1,x=y=0,F=1 | p₂(0,0)=1/(4π) | ∫(2π)⁻²exp(−‖z‖²)dz=1/(4π) | agrees; none |
| `measurable_Q` | duration [1/n,n], n≥1 | mass ≤log(n)/π; n=1 gives 0 | finite cover of positive durations | σ-finiteness supported; none |
| `continuous_integral_Q` | F=0; general supported 0≤F≤1 | 0; bound log(b/a)/(2π) | 0; integrable majorant independent of endpoints | dominated-convergence route valid; none |
| `bridge_disintegration` | F=1; x∉D | Eₓτ_D; 0 | time integral of survival; 0 | agrees; none |
| 2.2 `times` | t≥T>0 | ∫_T^∞dt/(2πt²)=1/(2πT) | required duration density | agrees; none |
| `rooted` | root area a, D=ℂ,t≥T | a/(2πT) | a times duration mass | agrees; none |
| `Λ` | same event expressed via duration and no root location | quotient retains T and direction | no factor 2 or reversal quotient | definition agrees; none |
| `X` | zero noise; midpoint of standard noise | 0; E‖b(1/2)‖²=1/2≤EX² | nonnegative diameter; nonzero second moment | agrees; none |
| `diameter_moment` | b=W−uW₁ in each coordinate | X²≤16(sup‖W¹‖²+sup‖W²‖²) | expectation ≤16(4+4)=128 | finite bound; none |
| `mass_large` | X>0; X=0; finite-area D | ∫ε²/X²∞dt/(2πt²)=X²/(2πε²); 0 | area(D)EX²/(2πε²) | agrees without boundedness; none |
| separated hitting sets | separation δ>0, area(D)<∞ | simultaneous hit implies diameter≥δ | mass ≤area(D)EX²/(2πδ²)<∞ | true; open/closed hitting measurable via compact trace |
| `loop_mass` | empty D; nonempty ball | zero measure; ≥c∫₀ᵗ⁰t⁻²dt=∞ | σ-finite in both; infinite only when nonempty | agrees; none |
| `loop_restrict` | U=∅; U=D; general U⊆D | 0; Λ_D; containment indicators multiply to 1_inside(U) | Λ_U | agrees; none |
| open exhaustion | any compact trace in ⋃Dₙ | eventually contained in one Dₙ | indicators increase to 1 | countable additivity applies; none |
| 2.3 `rootedAt` | t>0, root region area a | a | each closing bridge is a probability | agrees; none |
| `reroot` | u=0,1; two observation vertices | identity; pₛ(x,y)pₜ₋ₛ(y,x)/pₜ(0,0) | same cyclic product after root change | agrees; none |
| `mark_root` | g=1, fixed duration t | t·dt/(2πt²) | dt/(2πt)=pₜ(x,x)dt | agrees; none |
| 3.1 `two_marks` | g=h=1; split time s∈(0,t) | weight t²; density after first mark ds·dt | variables (s,t−s), Jacobian 1; two positive durations | no 1/2 factor; none |
| 3.2 `Q_transport_ae` | φ(z)=2z on bounded D | time Jacobian 4; endpoint Jacobian 4 | cancellation leaves the same integrated path measure | agrees; none |
| bounded exit identification | image exit σ; terminal clock A | σ≥A; bounded image gives σ<∞ | A≤σ<∞; interior terminal value contradicts source exit | route valid; none |
| every-endpoint zero extension | m≤‖φ′‖²≤M, a≤S≤b | mT≤S≤MT | a/M≤T≤b/m, trace in compact K⊆D | closed support stays admissible; none |
| `Q_transport` | diagonal [a,b], φ(z)=2z; different components | log(b/a)/(2π); 0 | log(4b/4a)/(2π); 0 | repaired full generality agrees; none |
| 3.3 `conformal_invariance` | dilation 2; empty D | area×duration factor 4·4/16=1; 0 | original loop density; 0 | agrees; none |
| two-mark removal/exhaustion | weight ‖φ′‖² twice; arbitrary open D | image weight S²; S>0 finite | division by S² restores measure; Dₙ exhausts D | route valid; none |
| 4.1 `intensity` | θ=0; θ=2 | 0·Λ=0, including 0·∞; 2Λ | zero and doubled rates | agrees; none |
| `cutoff` | n=0,1 | radius 1, threshold 1; radius 2, threshold 1/2 | increasing sets | agrees; none |
| `finite_cutoffs` | ε=1/(n+1), spatial ball radius n+1 | mass ≤θ·EX²·(n+1)⁴/2 | finite for every n; omitted constants have mass 0 | agrees; none |
| `soup_enumeration` | θ=0; θ>0, ball B⊆D | all absent; N(inside B)=∞ | Dirac sum 0; countable-base simultaneous infinite counts | quantifiers agree; none |
| finite-area counts and cutoff limits | fixed finite-area U, thresholds 1/k | each rate ≤θ·area(U)EX²k²/(2π) | finite count a.s.; countable intersection covers all positive thresholds | true; none |
| `soup_exists` | θ=0; general σ-finite intensity | δ₀; poissonLaw(intensity) | unique Poisson sampling law | proved interface check; none |
| 4.2 `soup_restriction` | U=∅; U=D | pair (0,N); pair (N,0) | Poisson retained measure, independent complementary restriction | proved interface check; none |
| `soup_transport` | dilation 2; identity | intensity θΛ_(2D); θΛ_D | same multiplier, transported domain | proved interface check; none |
| `soup_restriction_law` | U=∅ | P.map(const 0)=δ₀ | poissonLaw(0)=δ₀ | supplied σ-finiteness; proof elaborates |
| `soup_transport_law` | identity; θ=0 | original law; δ₀ | poissonLaw(θΛ_D); poissonLaw(0) | supplied σ-finiteness; proof elaborates |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | StochasticCalculus §1.4 | yes, on main | yes | `TauCetiRoadmap/StochasticCalculus/README.md`, lines 759–773: scaling, independent products, bridge covariance and conditional endpoint kernel. |
| 3.2, almost-everywhere step | StochasticCalculus §7.2 | yes, on main | yes | Same README, lines 2555–2573: joint planar inverse clock, strict increase and independent continuation at finite lifetime. |
| 3.2, every-endpoint step | StochasticCalculus §7.2 | yes, on main | yes | Used through the almost-everywhere step; endpoint continuity is proved locally in §§1.2 and 2.1. |
| Scope and ownership | SpatialPointProcessFoundations §§5.1, 6.1 | yes, on main | yes | `TauCetiRoadmap/SpatialPointProcessFoundations/README.md`, lines 375–393 and 512–529; general Poisson construction, mapping and restriction. Actual imports here use Tau Ceti. |

Downstream use: every-pair integrated bridge transport, from the Summary and §3.2, 6 clauses: open D,V → Conventions; holomorphic bijection → Mathlib `DifferentiableOn`/`BijOn`; prescribed x,y∈D → explicit binders; integrated measures → §2.1 `Q`; time change → §1.2 `sendArc`; equality, including x=y → §3.2 `Q_transport`. A scratch diagonal specialization elaborates with no extra hypothesis.

Downstream use: conformal loop measure, from the Summary and §3.3, 5 clauses: oriented duration-preserving quotient → §1.1; intensity normalization and σ-finiteness → §2.2; open-domain restriction → §2.2; conformal clock → §1.2; equality of image and target measures → §3.3. All appear on the actual carriers in Lean.

Downstream use: enumerable soup with independent restriction and conformal transport, from the Summary and §§4.1–4.2, 7 clauses: finite θ≥0 → `NNReal`; intensity → §4.1; unique law → Tau Ceti `poissonLaw` and §4.1; measurable enumeration → §4.1 with the standard-Borel cover theorem; finite cutoffs/infinite local counts → §4.1; independent restriction → §4.2 and `indepFun_restrict`; image law → §4.2 and `map`. A scratch application on arbitrary measurable Ω elaborates without an additional probability-measure binder: the Poisson hypothesis implies it.

- Sources: all 10 sampled sections checked, with 13 distinct locators opened: LW §2 pp. 5–6, §3.1.1 pp. 7–8, §3.2.1 (3) p. 8, §3.2.2 p. 9, §4.1 pp. 14–15, (15), (16), Proposition 6 pp. 15–16, §5.3 p. 21; LawlerBM Proposition 2.1 p. 17 and Theorem 1 p. 19; BN (85) p. 107 and (86) p. 108. The two-mark identity is derived from the stated one-mark and bridge-splitting targets, not attributed verbatim to Proposition 6. General-open soup statements are explicitly derived from restriction and the pinned Poisson API.
- Pinned library declarations: 27 consumed declarations opened, including bridge law/mean/covariance/endpoints in `TauCeti/Probability/BrownianMotion/Bridge/Standard.lean:100`, Wiener law in `TauCeti/Probability/BrownianMotion/WienerMeasure.lean:262`, compact Borel structure in `TauCeti/MeasureTheory/Constructions/BorelSpace/NonemptyCompacts.lean:60`, inverse/derivative in `TauCeti/Analysis/Complex/Conformal/Inverse/Function.lean:51` and `TauCeti/Analysis/Complex/Conformal/LocalDegree.lean:323`, maximal inequality in `TauCeti/Probability/Martingale/MaximalInequality/Lp.lean:587`, and continuity upgrade in `Mathlib/MeasureTheory/Measure/OpenPos.lean:114`.
- Poisson and enumeration hypotheses verified in `TauCeti/Probability/PointProcess/Poisson/Basic.lean:48`, `Construction.lean:71`, `Construction.lean:141`, `Construction.lean:156`, `Independence.lean:135`, `IntegerValued.lean:87`, and `TauCeti/MeasureTheory/Measure/IntegerValued/Enumeration/LocallyFinite.lean:89`: measurability, countable generation, standard Borelness and σ-finiteness have providers here. No topology or simplicity is hidden in `IsPoissonRandomMeasure`.
- Elaboration: the original module succeeds, with 28 `sorry` warnings only. All 71 named declarations were checked with `#check @name` in a copy and compared with the README; no required binder disappeared. Each of 28 admitted targets resisted `rfl`, `simp` and `infer_instance`; no exact pinned-library duplicate was found. The short interface proofs remain labelled checks.
- Automatic checks: the targeted build passed in the worker's run; independent dependency output is `depcheck: 165 roadmaps, 1142 edges, 0 problem(s)`; independent section output is `sections: 0 finding(s) against 6235f1f57aeb (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. No new supplier gap; the form failures are N01. The representative-choice flag is addressed below.
- Repository and description: head matches 56811ec; no change outside this new roadmap folder, no base roadmap to preserve, no fingerprint transition, and `metadata.toml` has `topic = "math.PR"` and `core = true`. Description matches the every-endpoint theorem, 28 admissions, seven interface proofs and one definitional check. No supplier added or dropped outside its stated list.
- Duplication: open-head/main search and board-package search found no second owner of Brownian loop measure or soup; pinned object searches found none. The same-name `segment` hit is the convex set constructor in `Mathlib/Analysis/Convex/Segment.lean:50`, not a timed Brownian segment. Scope, supplier and cited ownership sections were opened rather than inferred from names.
- Filed text: none found.

Overlap check: read ChordalSchrammLoewnerEvolution (#10360), PlanarGaussianFreeField (#10340), BrownianSnakeExcursions (main), PositiveSelfSimilarMarkovProcesses (main and #6810), and SelfSimilarFragmentations (main, #6810 and #10191); none owns planar loop measure or soup. Shared Brownian transformations remain owned by StochasticCalculus; shared Poisson laws by the pinned Tau Ceti API. Fixed-duration planar weighted arc measures and their cyclic quotient belong here. No dropped supplier id or conflicting change to this folder was found.

Source independence: 15 passages compared with 3 sources, including the sampled locators and five further passages (Summary, cyclic quotient, bridge splitting, endpoint-localization proof and Lean transport docstring); no copied prose found. Largest share: LW, 9 of 11 in-layer locator occurrences. LW's organization, §2 notation, §3 bridges/boundary measures, §4 loops and §5 bubbles, was compared with the roadmap: independent. The roadmap separates deterministic transport, measure construction, two-mark invariance and the Poisson collection; §§2.1, 2.3, 3.1 and 3.3 force their order through their stated needs.

Research link: Lawler–Werner (2004), Introduction and §5.3, connects these loop measures and Poisson soups to conformal restriction and SLE. Berestycki–Norris §9.4, Theorem 9.10, describes the subsequent loop-cluster construction of conformal loop ensembles. The roadmap's stated endpoint is the reusable loop-measure/soup library, not a claim to prove that cluster theorem.

Scope: mainstream mathematics — probability; Lawler–Werner, *Probability Theory and Related Fields* 128 (2004), 565–588, supplies the headline path/loop transport and soup. Venue verified in the [arXiv journal record](https://arxiv.org/abs/math/0304419). No cited author matches igor-kortchemski. The lowest rung uses pinned continuous-path, Brownian-bridge, Wiener and Poisson APIs.

## Not verifiable

- The description's separate local experiments and historical AI-audit claims are not included in the folder; their execution history was not independently verified. The mathematical claims they concern were checked here.

Automatic checks set aside as false positives: the representative-choice warning for `rep`; the choice is used only inside orbit-invariant expressions, whose representative identities and transport descent are explicit targets. No measurability of the arbitrary representative is assumed.

## Source issues

- **Misprint** in LW at Proposition 6 proof, printed p. 15: the source tests membership of the weight symbol T in the loop space; it should test membership of the loop γ; affects the proof.
- **Misprint** in LawlerBM at Proposition 2.1 proof, printed p. 17: the second integral retains subscript D after transporting its endpoint by f; it should use the image-domain subscript f(D); affects the proof.
- **Misprint** in BN at §9.4, first paragraph on printed p. 108: the source contrasts the unrooted loop measure with a measure labelled unrooted; it should contrast it with the rooted measure; affects nothing.

## For the human reviewers

- Lawler's *Brownian measures* and Berestycki–Norris's *Lectures on Schramm–Loewner Evolution* are unpublished supplementary notes, read on their authors' pages. The headline results also have the refereed LW source; no source prose is reused.
