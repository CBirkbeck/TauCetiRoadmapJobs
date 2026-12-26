<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46391#issuecomment-8094642011 -->
Red team round 2 pass b (claude) of 04f3586

Verdict: needs_changes

**Source independence:** 18 passages compared with 2 sources (8 of OAI26BSD at its locators, 10 of OAI26lib EC/Atlas.lean), none shared beyond technical terms of at most five consecutive words; largest share OAI26lib, 14 of 15 locator paragraphs; contents compared with OAI26lib's file list as the README's References give it: sections 1.1–3.10 follow those files in an order the needs lines force, Layer 4 splits one file into four sections; 21 of its 22 cited files could not be opened by this pass.

**Research link:** the sections state the elliptic input of the OpenAI Math Release preprint on the Birch and Swinnerton-Dyer conjecture (OpenAI, 2026) and its Lean library, whose route to rank equals order of vanishing takes the existence statement 4.14(d) as a hypothesis; rests on the README's Summary and OAI26BSD §§3.2–3.3, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit for the openai/math collection (OAI26lib, commit 25d68c0; OAI26BSD, preprint; both unrefereed). Field: number theory. No cited author is the pull request's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The comparison of χ_n with the Weil pairing (1.3(d)) is statable at the pins, and the module docstring says it is not

   The Summary's first headline says that χ_n "is the analytic Weil pairing of ℂ/(ℤ + ℤτ)", and the module docstring of `Suggested.lean` (lines 46–48) leaves that half of the headline out on the ground that "the pinned libraries have no analytic Weil pairing of a complex torus (it is ModularCurvesPartII §1.5)". An implementer reading this concludes that the acceptance test cannot cover the comparison. It can. ModularCurvesPartII §1.5 on main does not introduce a new pairing: it takes "the Tau Ceti pairing `e_N(S,T)=τ_S^*g_T/g_T`" and evaluates "the imported algebraic Weil pairing … on the corresponding torsion sections" of the lattice curve, and its Tau Ceti contract names `TauCeti.Isogeny.weilPairing`. Every carrier of the statement exists at the pins:

   - `TauCeti.Isogeny.weilPairing W N hN`, in `TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/MulByInt/WeilPairing/Basic.lean`, for an elliptic `W` over a separably closed field with `(N : F) ≠ 0`, additive in both variables on `Submodule.torsionBy ℤ W.toAffine.Point (N : ℤ)` with values in `Additive (rootsOfUnity N F)`;
   - `PeriodPair.weierstrassCurve` with its instance `L.weierstrassCurve.IsElliptic`, in `TauCeti/Analysis/SpecialFunctions/Elliptic/Uniformization.lean`;
   - `PeriodPair.weierstrassPointEquiv : ℂ ⧸ L.lattice.toAddSubgroup ≃+ L.weierstrassCurve.toAffine.Point`, which 2.4(b) already cites.

   So 1.3(d) reads, on native carriers: for τ ∈ ℍ, n ≥ 1, P, Q ∈ T² and n-torsion points S, T of `τ.periodPair.weierstrassCurve` with S the image of c(P̃) and T the image of c(Q̃) under `weierstrassPointEquiv`, `gridPairing β n P Q` is the value of `TauCeti.Isogeny.weilPairing _ n hn S T`. The lattice of the period pair (τ, 1) is ℤτ + ℤ = Λ_τ, the one 1.3(d) uses. I tested the statement on the instance of the README's own Check: n = 3, P = [(1/3, 0)], Q = [(0, 1/3)] give χ₃ = e(−1/3), and S, T are the classes of 1/3 and τ/3, where ModularCurvesPartII §1.5 gives e₃(1/3, τ/3) = ζ₃⁻¹ (its Check); the sign also follows from Tau Ceti's convention by the σ-quotient, e_N(S, T) = exp((η(λ)μ − η(μ)λ)/N) with μ = NS, λ = NT, and Legendre's relation η(1)τ − η(τ)·1 = 2πi, which gives exp(−2πi/N) at (1/N, τ/N).

   The smallest repair: state the comparison in `Suggested.lean` in that form (a proposed name such as `gridPairing_eq_weilPairing`, named in 1.3(d) as `gridPairing_perfect` is in 1.3(c)), import the two Tau Ceti modules, list `TauCeti.Isogeny.weilPairing` and `PeriodPair.weierstrassCurve` in the Tau Ceti contract, and replace the docstring's second "Not stated here" item. I ran no Lean, so the binder form (the two torsion points as hypotheses, or as subtype elements built from P and Q) is to be settled by elaboration. The reply to the round-1 question, that such a statement "would be a new comparison: theta data fitting a curve", does not apply: no theta data enter, only τ, as in 1.3(d).

**Summary.** One finding (P2): the comparison of the Weil pairing of the grids with the Weil pairing of the lattice curve (1.3(d)), which the Summary lists inside the first headline, is statable at the pins, and the module docstring of `Suggested.lean` says it is not. One format note. The round-1 finding is repaired and the repair introduced no error. The mathematics of the fourteen sections, the seven Lean theorems and the supplier addition was recomputed by hand and no stated result was found false.

## Round 1: the earlier findings at this head

| earlier remark | state at this head | witness |
| --- | --- | --- |
| Round 1, passes a and b, F01: 4.11 and 4.13 rest on DeligneWeightsAndPurity §0.20, which main does not have | repaired | The route of 4.11(a) (line 337) now reads "ℂ_p is separable … (Tau Ceti `PadicComplex.separableSpace`), hence second countable (Mathlib `UniformSpace.secondCountable_of_separable`), so #ℂ_p ≤ 𝔠 (Tau Ceti `TauCeti.mk_le_continuum_of_secondCountableTopology`); as a complete nontrivially normed field it has #ℂ_p ≥ 𝔠 (Mathlib `continuum_le_cardinal_of_nontriviallyNormedField`)"; 4.13(d) (line 393) says "as in the route of 4.11(a)"; 4.12(a) (line 367) says "ℚ being perfect". No "0.20" and no name of the later roadmap occurs in the README, `Suggested.lean` or the addition. The four declarations exist at the pins with the hypotheses used (opened: second countable and T₀ for the upper bound; `exists_ringEquiv_extend` needs ℵ₀ < #E and #E = #L; `mem_range_algebraMap_iff_fixed` needs a perfect base field). DeligneWeightsAndPurity §0.5 on main states clause (ii) as the contract describes it. |
| Pass a C01, pass b N02: the needs line of 2.4 cites the added section by layer and in words | not changed, with a reason that holds | The supplier on main ends its Layer 4 at §4.4, so a signed citation of §4.5 on the needs line cannot resolve until the unit is in the supplier. The route, Status, Scope and contracts cite §4.5. Not raised again. |
| Pass a C02: the poles of ζ_Λ credited to EllipticFunctionsLiouvilleTheory §3.1 | repaired | Route of 2.4(c): "because ζ_Λ(w) − 1/w is the locally uniform sum of the terms of the lattice points l ≠ 0, each analytic near 0 (Tau Ceti `PeriodPair.hasSumLocallyUniformly_weierstrassZeta`), which `PeriodPair.weierstrassZeta_add_coe` carries to every lattice point"; §3.1 on main states ζ′ = −℘ and the quasi-periods in its opening sentence, as the contract now says. |
| Pass b C01: the addition's second route uses two declarations its needs line omits | repaired | The unit's needs line ends "for the alternative route Tau Ceti `PeriodPair.weierstrassSigma_two_mul`, `PeriodPair.logDeriv_weierstrassSigma`"; `weierstrassSigma_two_mul` at the pin states σ(2z) = −℘′(z)σ(z)⁴. |
| Pass b C02: the first route of 2.4(d) redoes a pinned declaration | repaired | "Tau Ceti `PeriodPair.exists_lattice_eq_smul_periodPair` gives c ∈ ℂˣ and τ ∈ ℍ with Λ = cΛ_τ, so s = c works". |
| Pass b C03: the witness for flipped primes names no curve | repaired | Conventions: "so for y² = x³ + 1 and ρ = −1 the prime 7 is flipped and 2√7·cos(θ_7 + π) = 4". Recomputed: 12 points mod 7, trace −4; the twist y² = x³ − 1 has 4 points, trace 4. |
| Passes a and b N01: docstring of `latticeMultiplier` labelled 1.2 | repaired | "2.5: the multiplier `μ(l, x) = ε(l)·φ(l, x)`". |
| Pass a N02 (the unit's own Checks block), pass a N03 (SpecialFunctionsTheta §§1.1 and 4.1 on the needs line) | not changed, with reasons that hold | The supplier's old lines may not be edited; the two sections are the filed citations and exist on main. Not raised again. |

No repair introduced an error: each new sentence of the routes of 2.4(c), 2.4(d), 4.11(a), 4.12(a) and 4.13(d) was checked against the declaration it names.

## N01 — The manifest's locator for OAI26lib lists "RankCircuits/EC/World", which the README never cites; `World` is a declaration of EC/Atlas.lean (opened), as the locator line of 4.11 says. Drop the entry or name the file it means.

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | ModularCurvesPartII §1.5 | yes, main | yes | e_N((aω₁+bω₂)/N, (cω₁+dω₂)/N) = exp(−2πi(ad−bc)/N) for Im(ω₂/ω₁) > 0; its pairing is the pinned algebraic one (S01) |
| 2.4 | SpecialFunctionsTheta §§1.1, 1.2, 1.3, 4.1 and 4.2 | yes, main | yes | headings 1.1, 1.2, 1.3, 4.1, 4.2 present; the route uses 1.2, 1.3, 4.2 |
| 2.4 | EllipticFunctionsLiouvilleTheory §§2.1, 3.1 and 4.3 | yes, main | yes | 2.1: entire with every lattice vector as period is constant; 3.1: ζ′ = −℘, ζ(z + l) = ζ(z) + η(l); 4.3: addition theorems under ℘(z) ≠ ℘(w) |
| 2.4 | EllipticFunctionsLiouvilleTheory Layer 4 (its section on the chord law with ζ-slope) | the unit this package adds, id 4.5; main's Layer 4 ends at 4.4 | yes | reviewed below |
| 2.4 | ModularForms §10D | yes, main | yes | uniformisation |
| 2.4 | ModularCurvesPartII §§1.1 and 1.3 | yes, main | yes | |
| 2.7 | EllipticFunctionsLiouvilleTheory §2.1 | yes, main | yes | |
| 4.11 | DeligneWeightsAndPurity §0.5 | yes, main | yes, clause (ii) | E algebraically closed, #E = 𝔠, σ on a countable subfield extends to E ≅ ℂ |
| 4.13 | DeligneWeightsAndPurity §0.5 | yes, main | yes, clause (ii) | used at E = ℂ and E = ℂ_p |
| 4.14 | EllipticCurves Layer 3 | yes, main | yes | the Hasse bound; that layer has no numbered sections; its trace counts all projective points, 0 at additive reduction, as the Check of 4.11 says |

Named in prose and checked on main: EllipticFunctionsLiouvilleTheory §3.2 (its statement has the σ-quotient ∏σ(z − aᵢ)/∏σ(z − bᵢ)), SpecialFunctionsTheta §1.5, SpecialFunctionsLame §5.1 (its route names `PeriodPair.weierstrassZeta_neg`), ModularCurvesPartII §1.4a (the sign (−1)^(a+b+ab)), HeightsRationalPointsAndObstructions §§0.19, 0.23, 0.24. RankAndOrderOfVanishing §5.3 exists at the head of its open pull request and does not cite this roadmap, so the prose mention creates no cycle. The seven consumers, the two further parts and the two roadmaps named under "Words with other meanings" are packages on the board or open pull requests.

## Verified sound

**Declarations of `Suggested.lean`** (namespace `TauCetiRoadmap.EllipticCurveEnvironments`; the one `variable` line is `(β : HamelProjection) (T : ThetaData)` inside `namespace ThetaData`; no instance variables; the 38 elaborated types were compared with the README and none has lost a binder; no Lean was run by this pass).

| declaration | README | instance and values computed | result |
| --- | --- | --- | --- |
| `RealTorus`, `torusProj`, `torusLift`, `planeArea` | Conventions, 1.1 | lift in [−1/2, 1/2) through `AddCircle.equivIco 1 (−1/2)`; area((1,0),(0,1)) = 1·1 − 0·0 = 1 | agree |
| `HamelProjection` | 1.3(a) | nz ∈ ℤ² gives nβ(z) = β(nz) = nz, so β(z) = z; β(β z) = β z since nβ(z) ∈ ℤ² | agrees |
| `hamelPhase`, `gridPairing`, `gridPairing_perfect` | 1.3(b), (c) | area((k/n, l/n), (i/n, j/n)) = (kj − li)/n², times 2n·πi gives e((jk − il)/n); a lift moved by m ∈ ℤ² changes the exponent by n·area(·, m) ∈ ℤ; n = 3, (1,0,0,1): e(−1/3); converse of (b): area(βx, (0,1)) = u(βx), area(βx, (−1,0)) = v(βx) | true as typed for every β |
| `normalizedTheta`, `thetaLogDeriv` | 2.4(a) | e(−w/2)(1 − e(w))/(−2πi) = sin(πw)/π; both sides (sin πw/π)∏(1 − 2Qⁿcos 2πw + Q²ⁿ)/(1 − Qⁿ)²; multiplier at τ: −e^(−iπτ)e^(−2πiw) = −e(−τ/2 − w), log-derivative −2πi | agree |
| `TorusBichar`, `ThetaData`, `periodCoord`, `periodCoordInv`, `latticeMultiplier` | 1.2, 2.5 | c(c⁻¹w) = (Im w/Im τ)τ + Re w − (Im w/Im τ)Re τ = w; ε(1,0) = ε(0,1) = ε(1,1) = −1, ε(2,0) = 1 | agree |
| `ThetaData.gaugedFrame`, `symFrame`, `thetaSigma`, `thetaTranslate`, `frameChange`, `thetaSectionSpace` | 2.5 | Φ(l, y): exponent πi(area(l,y) − area(l,y) + area(l, βy)) = πi·area(βl, βy); σ(l + x)/σ(x): −φ(l,x) at (1,0), −e(−τ/2 − c)·e(τ/2)·e(c)·φ = −φ at (0,1); local expression of σ: s·θ(c(x) + t/s)·q(x,x)·e(v(x)t/s), derivative 1 at x = 0 | Lean bodies equal the README formulas |
| `ThetaData.exists_factorization` | 2.7(b) | d < 0: g = fψ_(−z)σ^(−d−1) ∈ S(0,0), g(z) = 0; d = 0: f = f(0)φ(z,·)² with z = l ∈ ℤ², empty product; d = 1: cψ_z, l = 0 | true as typed |
| `ThetaData.linearEquiv_thetaSections` | 2.7(d) | Φ(z,l)φ(z,l) = e(−area(l,z)) (Φ is not symmetric: λ(l,z)/λ(z,l) = e(−area(l,z))); l = (1,0): (−1)^d e(v(z)); l = (0,1): (−e(−τ/2))^d e(−u(z) − dw); Tau Ceti's law, opened: exp(2πiβ − πikτ − 2πikz) | α = d/2 + v(z), β = d/2 − u(z) |
| `ThetaData.xCoord`, `yCoord`, `periodicZeta`, `FitsCurve`, `shortWeierstrass` | 2.5, 3.8, 3.10 | ζ at [(0,1/2)]: L(−τ/2) = πi, 2πi·(−1/2) = −πi, sum 0; g₂³ − 27g₃² at (−4a, −4b): −16(4a³ + 27b²) | agree |
| `exists_thetaData_fitsCurve`, `ThetaData.FitsCurve.exists_addEquiv_point` | 3.10(a), (b) | (a,b) = (0,1): (p,q) = (0,−4), p³ − 27q² = −432 ≠ 0; (℘′/2s³)² = x³ + ax + b under the fit | true as typed |
| `ThetaModel`, `ThetaModel.periodicZeta_act` | 3.10(c), (d) | D(Q) = ζ(g·Q) − g(ζ(Q)) is additive because m(g·P, g·Q) = g(m(P,Q)) (unique chord slope; both 0 when P, Q or P + Q is 0); at 2-torsion both sides 0 | true as typed |
| `ComplexPlace`, `ComplexPlace.absVal`, `ThetaModel.IsGoodPrime`, `MetrizedThetaModel` | 4.11 | field by field against 4.11(c) and against the collection's `World`, `Model.Good`, `Geo` (opened); parallelogram law at (0,0), (0,Q), (P,P): N(0) = 0, N(−Q) = N(Q), N(2P) = 4N(P) | agree |
| `ThetaBase` | 4.12 | 28 fields against the five bullets and the collection's `Base` (opened); ℓ good and δ < 1 on Γ force ‖g(x(P))‖ > 1 on Γ ∖ 0, no contradiction | agrees |
| `ThetaBase.rank_bound` | 4.12(a) | x(P) fixed by every automorphism, so rational; a subgroup of ℝ^r within C of every vector spans: (C + 1)e for a unit e orthogonal to the span is at distance C + 1 | true as typed |

**Adversarial pass, further rows.**

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 | G₀, G₁, G₂; z = (0.7, 0.2); z/0 | T², {0}, three points of norm 1/2; 0.3 < 0.7; 0·(z/0) = 0 ≠ z | holds | none |
| 1.2 | A = 0; (ℤ/2)² with (−1)^(ad−bc); ℤ/3 with ω^(xy); trivial on ℤ/2 | 1; 2·Σ_d(−1)^d = 0; Σ_t ω^(2t) = 0 ≠ 3; 2 ≠ 0 | holds, both controls separate | none |
| 1.3(d) | (i,j,k,l) = (1,0,0,1), n = 3 | supplier: exp(−2πi(1·1 − 0)/3); here e((0 − 1)/3) | conventions agree | S01 |
| 2.4(c) | w′ = w; general w, w′ | fourth identity: m = ℘″/℘′ = (6X² − g₂/2)/Y; third: the line through (℘(w), ℘′(w)) of slope m meets X = ℘(w + w′) at Y = −℘′(w + w′); D = L − ζ_Λ odd with constant derivative, so linear and it cancels in L(w+w′) − L(w) − L(w′) | holds | none |
| the added §4.5 | expansions at 0 and −w; 2w ∈ Λ | F, G both −1/z − ℘(w)z + O(z²); residue 1 at −w from −2℘′(w)/(−2℘′(w)(z + w)), and from ℘″(w)(z − w)/(℘″(w)(z − w)²) when 2w ∈ Λ; duplication: 2ζ(2z) = ℘″/℘′ + 4ζ(z) | route closes; pinned `weierstrassZeta_add`, `weierstrassP_add`, `derivWeierstrassP_add` all assume ℘(z) ≠ ℘(w), so no duplicate | none |
| 2.6 | translate; pull-back; ψ relations | φ(l,u)φ(u,l) = 1; ε(nl) = ε(l)^(n²); σ(x+l+z)φ(l+z,x) = μ(l,z)ψ_z(x)φ(l,x)² | holds | none |
| 3.8(d) | scaling by s | m = m_τ/(2s); 2s³(y(P) − y(Q)) = 2sm·s²(x(P) − x(Q)); 3x² + A = (x(P) − x(P+Q))(x(P) − x(Q)) + 2my(P) | holds | none |
| 3.9 | (2,3) on y² = x³ + 1; discriminant identity there | m = 2, 2P = (0,1), 3P = (−1,0); 144·16·(−12) + 36·756 = −27648 + 27216 = −432 = −16·27 | holds | none |
| 4.11(b), 4.14 | y² = x³ + 1 at 3, 5, 7; y² = x³ − 1 at 7 | nonsingular counts 3, 6, 12, traces 1, 0, −4; all points at 3: 4, trace 0; twist: 4 points, trace 4 = (−1/7)(−4) | holds | none |
| 4.13(a) | ℚ(i) at 2 and 5; ℚ(∛2) at 3 | h(x) − x = −2bi with b ∈ ℤ_(2), norm ≤ 1/2; norm 1 at 5 for x = i; Aut = 1 | holds | none |
| 4.13(b), consistency of adequacy | degree of ℚ(μ_(ℓ^(k(256+ℓ)))) against C·ℓ^(kC) | ℓ^(k(256+ℓ)−1)(ℓ − 1) must divide C·ℓ^(kC): forces (ℓ − 1) ∣ C and C about 256 + ℓ or more; primes below 11 lie in 𝔅 by the definition of a base | a constraint on environments, no contradiction | none |
| 4.13(d) | n·b_J ∈ main, 1 ≤ ∣n∣ ≤ d³ | d⁸ ∣ 32d⁴n with d odd gives d⁴ ∣ n, against ∣n∣ ≤ d³ | holds | none |
| 4.14(d) | r = 0; a rank-0 curve W | matching then asks a base whose curve has rank ≥ 1 and trace (ρ/p)·tr_W-compatible: a quadratic twist of positive rank, which exists | not trivially false; no route (T3) | none |

**Counts.** Declarations read: 38 of `Suggested.lean` (7 theorems, 31 definitions and structures) and the one declaration of the addition. Targets read: 14 sections with all clauses, the Conventions with their 7 witnesses, the comparison with the manuscript, the added unit; every line of both files. Locators verified: all 12 of OAI26BSD, with printed pages read from the running heads (§3.2 p. 24; Definitions 3.4–3.6 and Theorem 3.7 p. 25; §3.3.1.1 and Definition 3.8 p. 31; Definitions 3.9–3.10 and Lemma 3.11 p. 32; §3.3.1.5 and (3.5) p. 36; Definition 3.15 p. 37); 35 declaration names of OAI26lib EC/Atlas.lean, the one file of the library this pass could open. Checks tested: 44 of the README and 3 of the addition by hand where arithmetic (the two numerical Checks of the addition were not recomputed by this pass; both round-1 passes computed them independently). Supplier citations checked: 10 on needs lines, 9 in prose. Pinned declarations located: 56, of which 9 opened for their hypotheses.

**Headlines and padding.** Headline theorems (Summary): the Weil pairing of the grids with its comparison; factorisation and the isomorphism with `TauCeti.thetaSections`; theta models (existence, the isomorphism onto the complex points, equivariance of ζ at torsion points); bases have rank. All are stated except the comparison (S01). The existence statement 4.14(d) is a proposition the roadmap gives no route for, and the docstring says so. No declaration follows by one tactic or one library lemma; every definition is used by a stated theorem or by a structure one quantifies over.

**The supplier addition.** One unit, EllipticFunctionsLiouvilleTheory §4.5, for the end of Layer 4 ("Layer 4: the field ℂ(℘, ℘′)", whose last unit on main is `### 4.4`): a `###` heading, the next free id, stated for every lattice, no source line (derived from §§2.1, 3.1, 4.3, derivation checked above), no record line, no gap; its Lean declaration matches the unit and the binder style of the supplier's `weierstrassP_add`. No roadmap on main or open, and neither pinned library, states the tangent case or the identity for ℘″.

**Policy.** No `set_option`, no `lemma`, no sorry'd data, no pull-request number or machine path in the README, the Lean file or the unit. The pull request changes only the package folder.

Direction check:

```
depcheck: 154 roadmaps, 803 edges, 0 problem(s)
```

Section check:

```
sections: 0 finding(s) against 388f2c8305a8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Filed text: 20 sections compared (scope, statuses, owned elsewhere, notation, §§1–15, why it matters); departures: none. The rows `corrected:` of the round-1 repair for "Owned elsewhere" and §§11–13 (the items (v)–(vii) cited to pinned declarations) were checked against that finding and hold. The auxiliary torsion point as a datum of a job, the quantified extensions of 4.13(d) and the Hamel projection as a parameter state the filed statements for every admissible choice.

Source independence: 18 passages compared with 2 sources (8 of OAI26BSD at its locators, 10 of OAI26lib EC/Atlas.lean), none shared beyond technical terms of at most five consecutive words; largest share OAI26lib, 14 of 15 locator paragraphs; contents compared with OAI26lib's file list as the README's References give it: sections 1.1–3.10 follow those files in an order the needs lines force, Layer 4 splits one file into four sections; 21 of its 22 cited files could not be opened by this pass.

Research link: the sections state the elliptic input of the OpenAI Math Release preprint on the Birch and Swinnerton-Dyer conjecture (OpenAI, 2026) and its Lean library, whose route to rank equals order of vanishing takes the existence statement 4.14(d) as a hypothesis; rests on the README's Summary and OAI26BSD §§3.2–3.3, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit for the openai/math collection (OAI26lib, commit 25d68c0; OAI26BSD, preprint; both unrefereed). Field: number theory. No cited author is the pull request's author.

## Not verifiable

- The locators into the 21 files of OAI26lib other than EC/Atlas.lean: this pass could not open them. Round 1, pass a, records all 247 names as resolved; the statements they are cited for were checked here as mathematics.
- Elaboration: no Lean was run. That `Suggested.lean` and the addition's declaration elaborate rests on the repair's record (seven `sorry` warnings, no other message) and on the elaborated signatures supplied.
- The existence statement 4.14(d): no route; I checked only that it is the collection's `Existence` (opened) with β made a parameter, and that no degenerate case makes it trivially false.
- The binder form of the statement proposed in S01: its carriers were opened at the pins, the statement was not elaborated.

## Source issues

- none

## For the human reviewers

- **Licence.** `ThetaModel`, `MetrizedThetaModel`, `ThetaBase` and `ComplexPlace` of `Suggested.lean` restate, field for field under other names, `Model`, `Geo`, `Base` and `World` of openai/math, lean/OAI/NumberTheory/RankCircuits/EC/Atlas.lean; the filing gives Apache-2.0, files without a copyright line.
- **Arrangement.** Sections 1.1–3.10 correspond to the library's files of RankCircuits/EC one to one or two to one; the filed text fixes the section list and the needs lines force the order.
- **Not tested.** 21 of the 22 files of OAI26lib that the README cites were not readable by this pass; wording and locators were compared with EC/Atlas.lean and the manuscript only.
- **Headline.** The filed headline of this part, the existence statement 4.14(d), is not a theorem of `Suggested.lean`: the roadmap gives it no route (status T3 as filed).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "04f3586f8114dab6b5addba9a8bd04e2eeb35255", "job": "RT-EllipticCurveEnvironments~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
