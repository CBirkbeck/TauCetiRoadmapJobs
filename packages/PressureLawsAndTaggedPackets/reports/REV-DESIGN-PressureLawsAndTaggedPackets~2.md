<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40871#issuecomment-7905327406 -->
Review (codex) of 03a14ea

Verdict: accepted

**Source independence:** 20 passages compared with 2 source works, plus the repaired §5.6 route; no copied prose or reused material found. Largest share OAI26lib, 44 of 57 source-key locator mentions in numbered layers. Its module organization and OAI26RHE's contents were compared: the layer scopes and dependency order are independent of their expository arrangement.

**Research link:** The README and OpenAI (2026), OAI26RHE §§3.6.11–3.8 and OAI26lib `Analytic/DES/Response.lean`, connect the pressure interfaces and indicator-weight explicit formula to conditional calibration and critical-line theorems for Dedekind zeta functions, and ultimately to the preprint's elliptic and symmetric-power programme.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI mathematics collection's unrefereed publication, origin and fit here. OAI26lib carries the central interfaces and analytic/shadow targets; generalizations use the resolved library suppliers. The subject is number-theoretic analysis, and its lowest analytic carriers exist at the Mathlib and Tau Ceti pins.

**Summary.** The design is accepted: all five earlier findings are repaired, and no blocking finding remains. The repaired energy comparison, variable-spacing wash and completion conventions survive the computations below; the supplier contracts resolve at the specified heads and pins. There is one small correction covering three source-locator slips and no format notes. This is a design review; Lean elaboration is unavailable in this lane.

## C01 — Three source locators need the actual module or declaration name.

A reader following these locators cannot find the named definition or formula, although the mathematics is supported by the adjacent source declarations and the design's stated derivations. In §1.3 of `packages/PressureLawsAndTaggedPackets/design/README.md`, lines 163–164, symbols and words are assigned to `Spectrum/Test.lean`; OAI26lib defines `Word` and `Model.Symbol` in `Spectrum/Model.lean`, lines 31 and 74. In §2.7, line 544, the overlap declaration is called `overlap`; its source name is `Band.overlapMu`, in `Analytic/Local.lean`, line 18. In §4.2, line 1000, the source formula is called `glass_eq`; its name is `glass_explicit`, in `Analytic/DES/Wave.lean`, line 133.

Change those three source locators to the names above, and change the corresponding §1.3 and §2.7 `where` fields in `packages/PressureLawsAndTaggedPackets/design/plan.json`, lines 130 and 550. The proposed local name `TauCeti.PressureLaws.glass_eq` in the plan is a different matter and need not change. These corrections preserve the statements: for example `Band.overlapMu(A,A,1)=1/3` for the reference band, and the glass formula gives `glass_ℚ(2,1)=2L_ℚ(1/2)≈−0.09379847707`.

## Verified sound

The review covers the 43 numbered units, their routes and Checks, the opening claims, worked examples, scope, supplier contracts and corresponding plan entries. All five repairs were checked first; changed passages and the fifteen seeded targets were then reviewed afresh. For untouched, nonsampled material I retained the earlier round's explicit computed rows, rather than treating its prose summaries as mathematical evidence. The new computations below also cover every headline and every formerly defective mathematical passage. There are no supplier additions, declared gaps, competing copy of this roadmap on main, prohibited suppliers, executable algorithms, admitted data definitions or `set_option` in the design. Both cited source works have one manifest entry; no source fetch or manifest change was needed, and no author-flagged unverified locator was found.

Layer 2 defines conditions on arbitrary setups; it does not assert instances of them. The unramified-prime condition belongs to the local rebate statement and does not restrict the final prime-count theorem to selected primes. The analytic statements in Layers 3 and 4 retain arbitrary number fields, including mixed signatures. Where OAI26lib assumes Galois, the design supplies its separate general derivation through the resolved theta, completion, Riesz and Landau inputs. Galois and totally-complex assumptions remain where the colour argument and calibration use them.

### Earlier findings and corrections

All line references in this subsection are to `packages/PressureLawsAndTaggedPackets/design/README.md`.

| earlier remark | repaired passage | status and verification |
| --- | --- | --- |
| F01, Hartley sign | §1.10, lines 326–328: “`abs(har_σ(i)) = 1` for both embeddings” and “`har_σ(i) = Re + Im = ±1`”. | Repaired. The two signed coordinates are 1 and −1; both absolute values are 1, so the existing cube threshold is exactly `e^w≥2`. The plan agrees. |
| F02, pair sum versus energy | §5.6, lines 1169–1178: “the full double sum” is a spectral energy, and `2(down_K(A,m)+pairs(t,f,ideal_K(A,c)))` “is at most” `power_ℚ(t,f)+power_K(t,c f)−power_ℚ(t,c f)`. | Repaired. The missing diagonals and rational subtraction are present. For empty times, m=1 and c₀=1, both sides equal the K diagonal, whereas pairs alone is 0. `Power.power_bound` has exactly these initial-value hypotheses. |
| F03, fixed-spacing aliasing | §5.6, lines 1179–1187: “`a_N = L + 1/(N + 1)`”, “probability weights `1/((k + 1)H_N)`”, and “eventually at most `4/(abs(u)·H_N)`”. | Repaired. Normalization, moving spacing, the eventual qualifier and the zero-frequency exception are explicit. The table below evaluates the construction and its fixed-spacing negative control. |
| F04, raw product at a pole | Worked examples, line 1232: “For `Re s > 1`”; the following clause gives the values of the “entire function `ξ_ℚ`” at 0 and 1. | Repaired. At 0 the raw totalized product is 0 while the entire value is 1/2. The positive-real sign route in §3.6(e), lines 851–855, also uses analytic continuation and handles 1 separately. |
| F05, prospective owners | Summary, lines 12–14: instances “lie outside this roadmap” and belong to “its planned Parts II and III”; scope, lines 1275–1278: “no roadmap it cites states” those instances. | Repaired. The downstream list and both plan consumer entries now say planned and describe what those extensions would provide. Neither extension is used as a supplier. The available main, open-head and board indexes still supply no contract under those names. |
| C01, zero-strip locator | §3.6, lines 842–844, now assigns “`zeros_strip` and `no_real_zero`” to `Analytic/Zeta/Edge.lean`. | Repaired. They occur at source lines 97 and 135. `Formula.lean` remains the locator for the closed formula. |
| C02, moving abelian-field consequence | Scope, lines 1282–1285: “AnalyticNumberTheoryPartI §2.42” supplies the abelian reduction, followed by “GeneralizedRiemannHypothesisFromWindowBounds §5.1”. | Repaired differently, correctly. The former section on main states the character factorization; the latter is present on main and at PR #3027's head. The dropped §5.5 citation and dependence on its revision numbering are gone. |

The repaired patterns were sought elsewhere: Hartley signs in the plan and cube convention; pair/energy distinctions in §§5.1–5.7; frequency-zero and fixed-spacing claims in the wash and response route; raw versus normalized completion at 0 and 1 throughout Layer 3 and the examples; and prospective ownership throughout the overview, consumers, scope and plan. No recurrence requiring a finding was found.

### Seeded source checks

OAI26lib was read at commit `25d68c071b4859f800ddbe07a3d51f37830104d2`. Module paths below are relative to its `lean/OAI/NumberTheory/RankCircuits` directory. Declaration line numbers refer to the supplied source extraction. Printed page numbers for OAI26RHE were checked as printed numbers, not inferred from extraction page markers. The manuscript's constructed-instance statements are distinguished from the formal library's abstract interfaces.

| sampled target | source opened | statement, hypotheses and locator result |
| --- | --- | --- |
| 1.3 Signal models, symbols and words | `Spectrum/Action.lean`, Action, lines 109–126; `Spectrum/Model.lean`, Model 16, Word 31, Model.Symbol 74; OAI26RHE §3.4.9, printed p.185, continuing into §3.4.9.1, p.186 | Projection, norm and power laws agree. Words and symbol evaluation have the stated carriers. The manuscript is a constructed-system counterpart. Correct the module locator as C01 says. |
| 1.4 Two-sided ghost sequences | `WBase.lean`, δ 1020, Valid 1088, IsTeich 1318, Deep 1322, Ainf 1330, Teich_exists_of_seq 1438, teich_exists 1486, pflat 1518, xi 1528; `WAction.lean`, delta_support 83 and lift 143; `WTag.lean`, branchEval 27, branch 38 | The negative-index sequence, integrality recursion, depth and branch constructions agree. The chosen compatible root sequence is a parameter of the construction; the design does not silently identify this ring with a pre-existing Witt-vector or tilt API. |
| 1.5 Worlds: hits, quietness, tags and carrying | `World.lean`, World 32, label 37, Clears 49, proj 67, Forward 74, Hit 80, QuietThrough 83, Quiet 87, Carries 96, reflexivity/transitivity 103/109; `WTag.lean`, Tag 114 | Projections, order-zero ideal powers, divisibility and all carrying quantifiers agree. |
| 1.6 Reads, tests and recoverability | `Flow/Test.lean`, Ports 18, Read 33, Test 39, Agree 83, Determines 86, Can 89, LE 95 | The read-depth direction, universal pairs of signals and recoverability relation agree. No injectivity of every read is assumed. |
| 2.2 Probing | `DeskTheory/API.lean`, Sound 143–166 and Probing 169–181; OAI26RHE §3.4, printed p.173 | Soundness loss, scale, quietness and digit thresholds agree. The paper describes one system, whereas this section states an interface. |
| 2.7 Rebates | `Analytic/Local.lean`, Band.overlapMu 18, AddBound 32, RebatesAt 40, tag 43, multi 49, Rebates 69 | Coordinate reduction, strict small-depth condition, Galois and unramified hypotheses, and the multi-collision loss agree. C01 corrects only the overlap name. |
| 3.3 Mellin transform of the charge | `Analytic/Zeta/Mellin.lean`, log_integral 76, cell_mellin 105, moment_mellin 156 | The source's enclosing Galois hypothesis was checked. The design explicitly derives its arbitrary-field formula place by place, using Γℝ/2 at real places and Γℂ/4 at complex places, so it does not attribute the greater generality to that source theorem. |
| 3.5 Spectrum and zeros of completed Dedekind zeta | `Analytic/Zeta/Modulus.lean`, RH 22; the native completion and RH declarations listed below | The source gives the spectrum-line predicate. The identification with the native entire completion and the RH predicates is supplied by §§3.4–3.5 and the named suppliers, not claimed to be a theorem in Modulus. |
| 3.8 Effective count of primes from the zeros | `Analytic/PNT.lean`, W 23 and Effective 29; `Analytic/Zeta/PNT.lean`, effective 107; OAI26RHE §3.8, printed p.287 | The rational `P(1/2)` conclusion uses the RH implication in RankAndOrderOfVanishing §4.1(b). The paper's prime-ideal estimate with exponent 11/20 is explicitly distinguished from this rational 1/2 statement. |
| 4.1 Glass functions and four-corner kernels | `Analytic/DES/Wave.lean`, glass 118, flash 160, toll 165, kernel 187, kernel_sum 192, toll_ne 225 | The factors, time difference, corner signs and nonzero toll agree. The general-field version uses the preceding general zero analysis; the source's Galois binder is not overlooked. |
| 4.2 Glass formula | `Analytic/DES/Wave.lean`, glass_explicit 133 | Correct specialization of §3.7, with the proper x/y orientation and homogeneity. The only slip is the source declaration name in C01. |
| 4.3 Totally-complex fields on short bands | `Analytic/DES/Trace.lean`, diagonal 52 | Source assumes Galois and totally complex. The design's derivation from its general §4.2 removes only Galois; it retains total complexity and b≤2a. Both retained assumptions have separating numerical controls below. |
| 5.2 Fading and merge inequality | `Analytic/DES/Fade.lean`, Fade 134 and fade 142; OAI26RHE §3.6.11, printed p.266, and equation (3.24), p.272 | Source binds Galois, Laws, Harvest, Rebates and WAPI. The finite-group colour calculation works on a nonabelian group. The manuscript's invocation of Lemma 3.20 is not imported as a proof of RH. |
| 5.6 Shadows have nonnegative height | `Analytic/DES/Power.lean`, power 47, power_eq 84, power_bound 113; `Wash.lean`, interval 56, weight_slot 93, energy fee 123, avoids_alias 202, wash 232; `Response.lean`, Shadow.response 146, emitter 183, Shadow.resolve 212 | The repaired proof route now matches the complete diagonal comparison, probability normalization, moving spacing, nonzero-frequency limit and finite spectral cancellation. The theorem retains Galois. |
| 5.8 Destruction | `Analytic/DES/Response.lean`, WAPI binder 246 and destruction 249; `Analytic/DES/Caps.lean`, caps | The conclusion is caps plus the conditional coarse-to-calibration/prime-count implication. It asserts no Coarse instance and no unconditional RH. All setup and Galois/totally-complex quantifiers agree. |

Five further wording comparisons were made in §§1.10, 3.4, 3.6, 3.7 and 5.7, against `Hartley.lean`, `Xi.lean`, `Formula.lean`/`Edge.lean`, `Explicit.lean` and `Shadow.lean`. In particular `Explicit.explicit`, line 138, has 0<x≤1, and `Fade.close`, line 159, retains total complexity and the universal nonnegative-shadow hypothesis. The repaired §5.6 route was compared separately with all three modules it cites.

### Adversarial computations

Decimals below evaluate finite expressions, not an uncertified truncation of the Dedekind zero sum. A two-point artificial spectrum tests the algebraic corner convention only; it is not asserted to be the spectrum of a number field. Infinite identities and implications are supported by the source and supplier checks above and below. Retained rows for untouched targets are identified explicitly after the table.

| statement | instances tried | values on the two sides or competing models | result | change |
| --- | --- | --- | --- | --- |
| 1.3 projection partition | Point model, cuts with constants 1, −1 and 0 | At the point 1 the two projections give 1+0=1 and 0+1=1 for nonzero cuts; at the excluded zero cut they give 0+0=0≠1. | Nonzero-cut hypothesis is essential. | None. |
| 1.4 ghosts and depth | p=2,3; j=0,1; depth 0 and 1 | ξ ghosts are (0,−2) for p=2 and (0,−24) for p=3. Choosing ghost₀(ϖ)=1 instead gives 1 and 2 at index 0. Deep₀ has no tested natural index; at depth 1, a unit at the tested coordinate would require 1≤1/p, false. A constant p⁻¹ sequence has norm p>1 and fails validity. | Sign, integrality and depth differ from the plausible wrong conventions. | None. |
| 1.5 tags and carrying | Order 0; point world; zero and unit signals | The zeroth ideal power contains 1. At a full-cell projection, 0 lies in the branch ideal and 1 does not; on a positive cell the point-world projection is 0, so every positive-order tag holds there. Identity carrying preserves 0 and divisibility. | Order zero is not confused with positive order. | None. |
| 1.6 recoverability | Alphabet {0,1}; identity read at depth 1 | At requested depth 0 the two observed values are 0 and 1. At requested depth 2 no read qualifies: observations coincide while desired identity outputs remain 0 and 1. The probes id and constant 1 differ by −1 and 0. | Correct depth inequality and both directions of determination. | None. |
| 1.10 repaired Hartley Check | i in ℚ(i) at the two embeddings | Re+Im gives 1 and −1, with absolute values 1,1; the cube bound is 1≤e^w/2, hence e^w≥2. Using only Re would give 0,0. | F01 repaired. | None. |
| 2.2 probing loss | U=(1,2), a=1,b=0; k=m and k=m+1 | Mass(U)=1/2. Losses are 0 and 1/2 respectively. Modulo p⁰ there is one residue. | Natural subtraction and digit boundary agree. | None. |
| 2.7 overlap and rebates | A=(1,1.5), B=(2,3); r=1,2; m=0 | overlap(A,A;1)=1−2/3=1/3; overlap(A,B;1)=max(0,1/2−2/3)=0; overlap(A,B;2)=1/2−1/3=1/6. The tag loss at m=0 is 0. | Reciprocal endpoints and scaling agree. | C01 is locational only. |
| 3.3 Mellin constants | ℚ, s=2; signature (1,1), s=2 | Rational transform is π/12≈.2617993878; omitting 2⁻¹ gives π/6≈.5235987756. For (1,1), (Γℝ(2)/2)(Γℂ(2)/4)=1/(16π³)≈.002015720902, equal to 2⁻³Γℝ(2)Γℂ(2). | Degree/signature normalization agrees, including a mixed signature. | None. |
| 3.4 completion endpoints | ℚ, ℚ(i), ℚ(√−3), ℚ(√2) | pole_K is respectively 1/2, 1/8, 1/12 and log(1+√2)/2≈.4406867935. Thus ξ_K(0)=ξ_K(1)=pole_K. The native unscaled rational entire completion has endpoint value 1, and 2⁻¹·1=1/2. | Cleared poles are nonzero and the scale is correct. | None. |
| 3.5 zero orders | Cleared poles 0 and 1; nonzero scalar 2⁻ⁿ | Completed meromorphic order at each pole is −1; normalized entire order there is 0. Neither is a positive zero order. Away from the poles the scalar has order 0, so multiplying changes a zero order m to m+0=m. | Spectrum excludes poles and preserves multiplicity. | None. |
| 3.6 and repaired rational example | Rational s=0,1,2 and 1/2 | Raw product at 0 is 0, but entire ξ(0)=1/2; ξ(1)=1/2. At 2, the displayed product is π/6. At 1/2 its continued value is approximately .49712078>0 because −Γℝ(1/2)ζ(1/2)/8>0. | Domain restriction and real-zero exclusion agree. | F04 repaired. |
| 3.7 indicator formula | ℚ, x=1 and 1/2 | At 1 every term and the elementary side are 0. At 1/2 the elementary terms are −.3465735903+.4304863877−.1308120359=−.04689923853; the prime ramp is 0. Replacing the gamma constant by the competing log(2π) convention gives .1263875566. | Distinguishes the archimedean constant and endpoint cutoff. | None. |
| 3.8 effective count | x=0 and log2 | At 0, abs(θ(1)−1)=1 and RHS=C, requiring C≥1. At log2, LHS=2−log2≈1.3068528194 and RHS=C√2(1+log2)²≈4.054C. Replacing (1+x)² by x² gives 0 at x=0. | Uniform lower endpoint is substantive. | None. |
| 4.1 four-corner convention | Formal spectrum 1/2±2i; A=(1,1.5), B=(2,3); (i,j)=(0,1),(2,3) | For 1/2+2i, toll≈.01653812425+.08861715363i, denominator abs(z)²=4.25. Direct four corners at (0,1) give −.1749232757099301; the toll/carrier sum gives −.1749232757099302+0i. At (2,3), direct corners give −.17492327570993021. Equal glass arguments give 0 termwise. | Sign, j−i direction, nonzero toll and common-shift invariance agree. | None. |
| 4.2 glass formula | ℚ and ℚ(i); (1,1),(2,1) | At (1,1), both expressions are 0. For ℚ at (2,1), glass=2L(1/2)=−.09379847706675265; for ℚ(i) it is −.3574959909289035. | Homogeneity and orientation agree with the indicator formula. | C01 is locational only. |
| 4.3 short-band identity | ℚ(i), reference band; ℚ, reference band; ℚ(i), band (1,3) | First kernel=4target=.3953747081611132. For ℚ, kernel=.06823414067881484 while 2target=.10179332992996293. For (1,3), kernel=.2108682602925462 while 4target=.44191732047919496; difference=−log2/3. | Both total complexity and shortness have negative controls. | None. |
| 4.4 zero criterion | e^(t/4), e^(it), hues producing σ=2,−2,0 | e^(t/4)≥0 has Laplace pole 1/4 with residue 1. The modulus of e^(it) is 1 and its pole is i. The σ=2,−2,0 inequalities give respectively G≥−Ct/3, G≤Ct/3, and abs(G)≤Ct. | A lower bound alone needs the no-real-zero hypothesis; both signs yield the two-sided criterion. | None. |
| 5.2 nonabelian colour law | S₃, n=6, colours a=−1/6 and b=1/2 | The first colour has probabilities 1/36 at identity and 7/36 at each other element, summing to 1. The expected collision factor at identity is 7/12, equal to ab·6+1−ab; at a transposition it is 13/12=1−ab. | No abelian assumption or c≥0 is needed. | None. |
| 5.3 shadow quantifiers | Empty times, m=1, ℚ(i), reference band | down=.1976873540805566, pairs=energy=0. H=−.1 still gives down+H=.0976873540805566>0. | The empty test alone does not imply H≥0; universal tests and m>0 matter. | None. |
| 5.4 shadow line argument | Hues 0,1,−1/n | Blends are G_ℚ, G_K, and −G_K/n+(1+1/n)G_ℚ. A lower bound −Bτ for the third and bound E for G_ℚ give G_K≤nBτ+(n+1)E. | Upper and lower bounds have the correct signs and degree factor. | None. |
| 5.6 repaired power comparison | Empty times, m=c₀=1, ℚ(i), reference band | pairs=0; full K power=.3953747081611132; 2down=.3953747081611132; rational powers cancel. | F02's failed identification is replaced by the correct inequality, here equality. | None. |
| 5.6 omitted diagonals | Algebra test: PSD matrices K=((4,1),(1,2)), Q=((1,.5),(.5,3)); f=(1,.5), c=(1,−.5) | 2(down+pairs)=4.25; Q(f)+K(cf)−Q(cf)=4.9375. Difference .6875 is precisely the omitted positive high diagonal. | Checks the inequality mechanism; these matrices are not claimed to come from fields. | None. |
| 5.6 repaired wash | L=1, u=2π; N=0,1,3,6; first harmonic block reaching N+1 | H_N=1,2.0198773449,4.0039796097,7.0000532703; normalized masses all 1. Fees a_N/H_N=2,.7426193495,.3121894020,.1632640637. Probe moduli=1,.1304316765,.0485745084,.0244694848; bounds 4/(2πH_N)=.6366197724,.3151774408,.1589967568,.0909449897. | Bound need not hold at N=0; the eventual qualifier is correct. At zero frequency the probe remains 1; at fixed spacing 1 and u=2π it is also always 1. F03 repaired. | None. |
| 5.6 hue and cancellation route | n=2, sup abs(p)=1, b=4; p=−1; formal pair of frequencies ±u | p+b=3≥1 and c=−1/3≥−1/2. More generally b=1+(n+1)R gives p+b≥1 and (n+1)p+b≥1. For A=reference band, m=1 and p(t)=−2cos(ut), the limiting Fourier coefficient at ±u is −1, so flash−flash=0. | The hue bound and finite-frequency emitter cancel the intended chord; rational zero ordinates exclude u=0. | None. |
| 5.7 calibration | n=2, ε=.1; short-band diagonal | Failed calibration supplies H=−nε=−.2, contradicting H≥0. Since kernel=2n·target, down/n=(m² kernel/2)/n=m²target. | Strict sign and factor agree. | None. |
| 5.8 destruction | Caps at m=0; coarse implication at x=0 | Caps loss is 0. The consequent prime bound is 1≤C at x=0. The statement has the form Coarse⇒Calibrated∧P(1/2), with no Coarse existence asserted. | The conditional conclusion matches §2.11 and its supplier. | None. |

For unchanged targets outside this sample, the earlier table supplies computed controls for §§1.1–1.2, 1.7–1.9, 1.11, 2.1, 2.3–2.6, 2.8–2.12, 3.1–3.2, 5.1 and 5.5. These include Λ((1,2))=1/2 and its logarithmic moment log2; angular weights 1,0,1 for the empty, positive and negative one-normal chambers; seed-gate rate 240/589; dyadic threshold e⁴≈54.598≤64≤2e⁵≈296.826; discriminant factors 1,1,4 at discriminants 1,8,3; and the degree change −log2+y=−log4+(y+log2). Those rows carry values and concern unchanged statements. Their source and ownership claims were not used as substitutes for the current supplier audit.

### Supplier and library audit

Main was read at `a47988c64e2e`; the Mathlib pin is `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`, and the Tau Ceti pin is `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. RankAndOrderOfVanishing is the permitted new roadmap at PR #7620, head `8f1df4a`. Existing roadmap prerequisites were resolved on main; their open revisions were inspected for drift, not substituted for main as suppliers.

For the main README locators in the following table, LFunctions, ZerosOfLFunctions, ClassicalArithmeticCompletion and AnalyticNumberTheoryPartI are directly under `TauCetiRoadmap/`. RiemannHypothesisStatementsAndConsequences, PositivityOfDirichletSeriesWithKernels and GeneralizedRiemannHypothesisFromWindowBounds are under `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/`. The open supplier file is `TauCetiRoadmap/RankAndOrderOfVanishing/README.md` at the head just named. Repeated citations in the exact supplier contracts were checked against these same passages.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.11 | RankAndOrderOfVanishing §4.1 | Yes, PR #7620, README 585 | Yes | P(σ) quantifies over all y≥1. |
| 3.4 | LFunctions §1.2 | Yes, main README 295 | Yes | Theta inversion with the covolume and Euclidean dual; the trace-to-Euclidean comparison is imported separately. |
| 3.4 | LFunctions §3.5 | Yes, main README 675 | Yes | Completed Dedekind zeta, residue and functional equation for every number field. |
| 3.4 | ZerosOfLFunctions §0.2 | Yes, main README 145 | Yes | Entire normalization and nonvanishing at cleared poles. |
| 3.4 Check | ZerosOfLFunctions §0.2 | Yes, same passage | Yes | Endpoint values refer to normalized continuation, not a raw total product. |
| 3.5 | ZerosOfLFunctions §0.2 | Yes, main README 145 | Yes | Preserves orders away from cleared poles. |
| 3.5 | RiemannHypothesisStatementsAndConsequences §9.3 | Yes, main README 594 | Yes | RH of an analytic record via positive meromorphic orders. |
| 3.5 | RiemannHypothesisStatementsAndConsequences §9.5 | Yes, main README 806, Records clause 847 | Yes | Extended RH and the Dedekind-record equivalence. |
| 3.6 | ZerosOfLFunctions §5.6a | Yes, main README 1178 | Yes | Closed zero strip and summability with ordinate weights. |
| 3.6 | ZerosOfLFunctions §6.5 | Yes, main README 1627 | Yes | Boundary nonvanishing removes both edges. |
| 3.7 | ZerosOfLFunctions §1.4 | Yes, main README 338 | Yes | Gamma logarithmic derivatives and constants. |
| 3.7 Check | ZerosOfLFunctions §5.6 | Yes, main README 1129 | Yes | The rational zero-sum normalization used in the Check. |
| 3.8 | RankAndOrderOfVanishing §4.1 | Yes, PR #7620, README 585 | Yes | Only clause (b), RH⇒P(1/2), is used; not an unconditional conclusion. |
| Scope | RiemannHypothesisStatementsAndConsequences §8.4a | Yes, main README 177 | Yes | General first Riesz formula remains owned there. |
| Scope | ClassicalArithmeticCompletion §5.0 | Yes, main README 10264, formula 10280–10284 | Yes | Admissible-weight class-character formula. At x=z=1/2 its transform is .2426406871, equal to −x⁻¹ᐟ² times the indicator term −.1715728753. |
| Scope | PositivityOfDirichletSeriesWithKernels §6.3 | Yes, main README 149 | Yes | Laplace Landau input is imported. |
| Scope | PositivityOfDirichletSeriesWithKernels §6.4 | Yes, main README 175 | Yes | The meromorphic one-sided alternative used by §4.4. |
| Scope | GeneralizedRiemannHypothesisFromWindowBounds §5.1 | Yes, main README 821 and PR #3027 head | Yes | Dirichlet RH target; scope comparison only. |
| Scope | GeneralizedRiemannHypothesisFromWindowBounds §5.2 | Yes, main README 846 and PR #3027 head | Yes | Rational RH target; scope comparison only. |
| Scope | AnalyticNumberTheoryPartI §2.42 | Yes, main README 1990–2004 | Yes | Abelian Dedekind factorization into the required Dirichlet L-functions. It replaces the former moving §5.5 citation. |

The following pinned declarations were opened, with the limits of their supplied structure checked. File paths in this table are library-relative.

| pinned file and line | declaration inspected | supplied object and relevant limit |
| --- | --- | --- |
| `Mathlib/Probability/Distributions/Gaussian/Multivariate.lean`, 64, 70 | `ProbabilityTheory.stdGaussian` and probability instance | Product Gaussian transported by an orthonormal basis; the probability instance requires BorelSpace. The roadmap uses the ordinary Borel structure on its finite-dimensional Euclidean spaces. |
| `Mathlib/Probability/Moments/ComplexMGF.lean`, 72 | `ProbabilityTheory.complexMGF` | Integral of exp(zX); integrability and analyticity are not built into this definition. |
| `Mathlib/MeasureTheory/Measure/Map.lean`, 98; `Prod.lean`, 172, 1106; `Restrict.lean`, 50; `WithDensity.lean`, 38 | map, prod, restrict, withDensity, `lintegral_lintegral_swap` | Native measure operations. The Tonelli statement has its SFinite/measurability hypotheses; counting lattices and the stated Borel measures meet the intended use. |
| `Mathlib/Analysis/InnerProductSpace/Defs.lean`, 113; `Mathlib/LinearAlgebra/FiniteDimensional/Defs.lean`, 74 | `InnerProductSpace`, `FiniteDimensional` | The first class alone permits a seminormed carrier; the roadmap explicitly asks for finite-dimensional real inner product spaces with their Euclidean structure. Finite dimensionality is Module.Finite. |
| `Mathlib/NumberTheory/Padics/Complex.lean`, 141; `Mathlib/Topology/MetricSpace/Ultra/Basic.lean`, 50; `Mathlib/Analysis/Normed/Module/Basic.lean`, 271 | `PadicComplex`, `IsUltrametricDist`, `NormedAlgebra` | Native scalar carrier, ultrametric predicate and compatible algebra norm. None supplies the new cell projections. |
| `Mathlib/FieldTheory/IsAlgClosed/Basic.lean`, 62; `Mathlib/LinearAlgebra/TensorProduct/Defs.lean`, 72 | `IsAlgClosed`, `TensorProduct` | Algebraic roots and scalar extension. The two-sided ghost construction remains a separate target. |
| `Mathlib/NumberTheory/NumberField/Basic.lean`, 106, 338 | `NumberField.RingOfIntegers`, `NumberField.RingOfIntegers.basis` | Integral closure with domain/nontrivial structure; integral basis for the coordinate reductions. |
| `Mathlib/RingTheory/FractionalIdeal/Norm.lean`, 62; `Mathlib/NumberTheory/NumberField/InfinitePlace/Basic.lean`, 371; `Mathlib/NumberTheory/NumberField/Discriminant/Defs.lean`, 40 | `FractionalIdeal.absNorm`, `InfinitePlace.prod_eq_abs_norm`, `NumberField.discr` | Norm, infinite-place multiplicities and discriminant convention. |
| `Mathlib/Analysis/SpecialFunctions/Gamma/Deligne.lean`, 46, 54; `Gamma/Basic.lean`, 340, 405; `Gamma/Digamma.lean`, 59, 62 | Γℝ, Γℂ, Gamma_zero, Gamma_eq_integral, digamma_one, digamma_one_half | Real/complex factors and constants; totalized Γ(0)=0 explains why raw products cannot give cleared-pole values. |
| `Mathlib/Analysis/Analytic/Order.lean`, 63; `Mathlib/Analysis/Meromorphic/Basic.lean`, 494; `Order.lean`, 50; `TrailingCoefficient.lean`, 38 | analyticOrderNatAt, MeromorphicOn, meromorphicOrderAt, meromorphicTrailingCoeffAt | Analytic order uses natural truncation; these notions alone do not ensure a nonzero entire function or summable zeros. The roadmap supplies those inputs first. |
| `TauCeti/NumberTheory/NumberField/CanonicalEmbedding/TraceDual.lean`, 255 | `TauCeti.NumberField.mixedEmbedding.mixedDual_idealLattice` | The Euclidean dual is the image of the trace-dual lattice, not a silently identified trace dual. |
| `TauCeti/NumberTheory/LFunctions/DedekindZeta/Completed.lean`, 236, 288, 298, 435 | completedDedekindZeta_eq_mul_dedekindZeta; residues at 1 and 0; completedDedekindZeta_one_sub | Product for Re s>1, residues and reflection at arbitrary number fields. |
| `TauCeti/NumberTheory/LFunctions/Data/DedekindZeta.lean`, 38; `TauCeti/NumberTheory/LFunctions/Zeros/Completion/Basic.lean`, 163 | dedekindZetaData; AnalyticLFunctionData.entireCompletion | Record with simple polar orders at 0 and 1; completion uses meromorphic normalization. Analyticity comes from continuation hypotheses, not from a bare record. |
| `TauCeti/NumberTheory/LFunctions/Zeros/Completion/GeneralizedRiemannHypothesis.lean`, 43; `Zeros/RiemannHypotheses/HalfPlane.lean`, 32, 54 | GeneralizedRiemannHypothesis; NumberField.ExtendedRiemannHypothesis; extendedRiemannHypothesis_rat_iff | Positive-order and zero-free-half-plane formulations, with the rational bridge. |
| `TauCeti/NumberTheory/LSeries/RiemannZeta/Basic.lean`, 286 | `TauCeti.riemannZeta_lt_zero` | Negativity on 0<σ<1, used with positive gamma factors in §3.6(e). |
| `TauCeti/NumberTheory/LFunctions/DedekindZeta/Riesz/ExplicitFormula.lean`, 164, 244 | dedekindZetaRieszZeroSide; rieszRemainder_one_eq_dedekindZetaRieszZeroSide | Zero side with multiplicities and first Riesz identity for every number field and y≥1. Thus the mixed-signature input exists at the pin. |
| `TauCeti/NumberTheory/LFunctions/DedekindZeta/EulerKronecker.lean`, 163, 212 | NumberField.eulerKroneckerConstant; logDerivFinitePart_dedekindZetaC_one | Finite part at 1 and its normalization, which cancel in the indicator identity. |
| `TauCeti/Analysis/LaplaceTransform/Basic.lean`, 94; `Meromorphic.lean`, 191 | TauCeti.HasLaplace; hasLaplace_toMeromorphicNFOn_or_exists_rightmost_real_pole_of_ae_le_exp | Eventual almost-everywhere upper bound and meromorphic continuation; the alternative real rightmost pole has negative real leading coefficient. Both signs are used for §4.4's two-sided argument. |
| `Mathlib/FieldTheory/Galois/Basic.lean`, 54; `Mathlib/RingTheory/Frobenius.lean`, 168, 225; `TauCeti/NumberTheory/NumberField/Frobenius/DecompositionGroup.lean`, 265 | IsGalois; AlgHom.IsArithFrobAt.eq_of_isUnramifiedAt; IsArithFrobAt.exists_of_isInvariant; Ideal.orderOf_eq_inertiaDeg_of_isArithFrobAt | Normality/separability, finite residue-field existence, unramified uniqueness, and Frobenius order equal to inertia degree; covered by §5.2's number-field hypotheses. |
| `Mathlib/NumberTheory/RamificationInertia/Galois.lean`, 261 | Ideal.ncard_primesOver_mul_ramificationIdxIn_mul_inertiaDegIn | The efg identity in the finite Galois setting; not a formula for arbitrary rings or inseparable extensions. |
| `Mathlib/NumberTheory/Chebyshev.lean`, 76; `Mathlib/NumberTheory/LSeries/WeakPNT.lean`, 98; `Mathlib/NumberTheory/LSeries/RiemannZeta.lean`, 186 | Chebyshev.theta; Chebyshev.tendsto_theta_div_atTop; RiemannHypothesis | Existing rational theta, qualitative PNT and RH predicate; none is planned again here. |

Object searches used the current main/open roadmap search and the board index, as well as both pinned libraries. Searches for the ghost construction, projection model, overlap mass, four-corner kernel and shadow interfaces found no second owner. Generic Gaussian measures, Witt-vector ghost maps, completed zeta records, Riesz formulas, Landau theory and Frobenius theory do not give these new constructions; the applicable general results are imported. The closest elliptic roadmap owns elliptic tent sums, not the Dedekind indicator-weight comparison here. No dropped supplier id, conflicting change to this roadmap, or dependency on numbering found only in an open revision remains.

Overlap check: read ZerosOfEllipticLFunctions (#7622), RankAndOrderOfVanishing (#7620), RiemannHypothesisStatementsAndConsequences, GeneralizedRiemannHypothesisFromWindowBounds and ZerosOfLFunctions (main and #3027), and LFunctions (main). Owners: elliptic tent sums—ZerosOfEllipticLFunctions; uniform P(σ)—RankAndOrderOfVanishing; RH predicates and general Riesz formulas—RiemannHypothesisStatementsAndConsequences; zero theory and entire completion—ZerosOfLFunctions; completed Dedekind zeta and theta inversion—LFunctions; unconditional Dirichlet RH—GeneralizedRiemannHypothesisFromWindowBounds. The pressure interfaces, measure comparison, four-corner specialization and shadows belong here. The results/headings closest-roadmap list supplied no additional candidates.

The dependency check returned:

```text
candidate: PressureLawsAndTaggedPackets is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
note: supplier RankAndOrderOfVanishing of PressureLawsAndTaggedPackets is not in the merge order; it must be inserted before PressureLawsAndTaggedPackets
depcheck: 58 roadmaps, 201 edges, 0 problem(s)
```

The section check returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankAndOrderOfVanishing (#7620 at 8f1df4a)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no UPWARD or CYCLE result. The insertion note concerns scheduling of a permitted new supplier and is not a defect. All 43 numbered units have Needs lines; every such line and the layer dependency paragraphs were read. The new §5.6 route lists its local prerequisites, including §5.1. No supplier gap, unowned prerequisite or section cycle was found.

### Headline and downstream-use check

The summary and plan name four headline groups: the measure completion and native-completion comparison (§§3.4–3.5); the indicator explicit formula and short-band consequence (§§3.7, 4.3); the kernel zero criterion and shadow implications (§§4.4, 5.4, 5.6); and destruction (§5.8). Each has the corresponding mathematical statement in the README. Coupons, engines and packets in Layer 2 are interfaces, not asserted instances.

There is no design-stage `Suggested.lean`, so there are no sorried theorems to probe for padding, no binder expansions, no imports to test and no module docstring to compare. Elaboration: **not available (this lane does not elaborate)**. No Lean command was run and no warning list is claimed. At the package stage, the existing number-field, completion and zero carriers permit genuine analytic statements; the substantive setup, ghost and shadow constructions must not be replaced by free Prop-valued stand-ins. Proposed names in the plan are proposals, not claims that a Lean declaration already exists. The README's library identifiers resolve at the pins; its mathematical formula notation is not an undeclared API catalogue.

Downstream use: measure completion and indicator formula, 7 clauses: arbitrary number field → §3.1 and native NumberField; theta measure → §§3.1–3.2; finite moments → §3.3; entire ξ and normalization → §3.4, LFunctions §§1.2, 3.5 and ZerosOfLFunctions §0.2; zero multiplicities and symmetries → §§3.5–3.6; cutoff 0<x≤1 and prime-ideal ramps → §3.7; mixed-signature gamma constants → §3.7 and the pinned Riesz formula. No clause requires Galois.

Downstream use: a shadow forces critical-line zeros and nonnegative height, 7 clauses: K a number field → §3.1; shelf and positive m → §§5.1, 5.3; all amplitudes and hues with uniform C,L → §5.3; singleton extraction → §5.4; no real rational zeros → §3.6(e); two-sided kernel criterion → §4.4; H≥0 for Galois K → §5.6 with its repaired Power/Wash/Response route. The source's Galois hypothesis remains in the last clause.

Downstream use: destruction, 8 clauses: arbitrary setup over F → §1.9; WAPI → §2.1; Laws → §§2.2–2.5; Harvest and Rebates → §§2.6–2.7; caps at every Galois K, embedding and m → §2.11 and §5.8's Caps route; coarse input at a Galois totally-complex K → §2.11; calibration → §§5.2–5.7 using §4.3; uniform rational prime count → §§5.4, 3.5, 3.8 and RankAndOrderOfVanishing §4.1(b). No clause supplies or assumes the existence of the prospective Part II/III instances without an explicit hypothesis.

### Wording, arrangement, reuse and scope

The fifteen sampled passages and five additional passages listed above were compared with the source text. No copied prose, clause-by-clause paraphrase of an expository passage, table, figure, exercise list or numerical-data reuse was found. Shared mathematical formulas and the source declarations used as locators are the necessary mathematical content, not copied exposition. There is no Lean file adapted from the external formalization in this design.

Inside the numbered layers, OAI26lib has 44 of 57 source-key locator mentions; OAI26RHE has 13. The formal library's module organization and the manuscript's contents were read. The roadmap's five layers do not map in order and scope onto a run of that manuscript's chapters: its pressure/coupon/calibration exposition precedes its analytic discussion, whereas here the analytic work is placed before the kernel and shadow consequences. The Needs lines force setting before interfaces, zero analysis before kernels, and interfaces plus kernels before shadows. The layers aggregate the dependencies of the final conditional theorems, rather than reproducing a source's table of contents.

Source independence: 20 passages compared with 2 source works, plus the repaired §5.6 route; no copied prose or reused material found. Largest share OAI26lib, 44 of 57 source-key locator mentions in numbered layers. Its module organization and OAI26RHE's contents were compared: the layer scopes and dependency order are independent of their expository arrangement.

Research link: The README and OpenAI (2026), OAI26RHE §§3.6.11–3.8 and OAI26lib `Analytic/DES/Response.lean`, connect the pressure interfaces and indicator-weight explicit formula to conditional calibration and critical-line theorems for Dedekind zeta functions, and ultimately to the preprint's elliptic and symmetric-power programme.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI mathematics collection's unrefereed publication, origin and fit here. OAI26lib carries the central interfaces and analytic/shadow targets; generalizations use the resolved library suppliers. The subject is number-theoretic analysis, and its lowest analytic carriers exist at the Mathlib and Tau Ceti pins.

## Not verifiable

- Lean elaboration is not available in this lane. No signature build, one-tactic probe or `#check @name` expansion was run; there is no design-stage `Suggested.lean`.
- OAI26lib was read as text at the stated commit, not rebuilt or independently proof-checked. Agreement with its declarations and hypotheses is not certification of that external build.
- The brief does not identify this design's pull-request author, so a personal-identity comparison with the source author OpenAI cannot be made. The source's identity and the maintainers' applicable scope decision are explicit; no authorship inference is made.
- No requested source text or contents page was inaccessible. No missing-reference request is needed. The planned extensions have no contract to inspect, and the design now says so without relying on one.

## Source issues

- **Misprint** in OAI26RHE at §3.6.11, printed p. 267: the source says multiplying the completed Dedekind zeta function by s−1 gives an entire reflection-invariant function; it should be multiplied by s(s−1), with analytic continuation at the poles; affects the proof.

For that entry, OAI26RHE lines 13614–13618 were checked against the printed page. Already at K=ℚ, the completion has residue −1 at 0; multiplying by s−1 leaves residue +1 there, whereas s(s−1) removes the pole. The design's §3.4 and repaired worked example already use the correct two-factor normalization, so this source slip creates no finding against the design.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "03a14ea1595bf5a7db61e626ea4b498e760b8c28", "job": "REV-DESIGN-PressureLawsAndTaggedPackets~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
