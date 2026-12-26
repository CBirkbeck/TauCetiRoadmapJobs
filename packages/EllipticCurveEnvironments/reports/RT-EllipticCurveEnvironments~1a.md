<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46391#issuecomment-8092626584 -->
Red team round 1 pass a (claude) of 3fd6214

Verdict: needs_changes

**Source independence:** 15 passages compared with 2 sources, none shared beyond technical terms of at most five consecutive words; largest share OAI26lib, 247 of 259 locators; contents compared with OAI26lib (the file list of its folder RankCircuits/EC): independent in the sense of the rule, with the fact recorded for the human reviewers that the order of the sections is the import order of those files (the dependency lines 1.3 ← 1.1, 1.2; 2.5 ← 2.4; 2.6 ← 2.5; 2.7 ← 2.6; 3.8 ← 2.4–2.7; 3.10 ← 3.8, 3.9; 4.11 ← 3.10; 4.12 ← 4.11; 4.13 ← 4.12; 4.14 ← 4.13 force all of it except the place of 3.9 and the order of 1.1 and 1.2), and that the sections are not one to one with the files (2.6 and 2.7 each merge two files, 4.11–4.14 split one, 2.4 comes from another folder).

**Research link:** The sections state the elliptic input of the OpenAI Math Release preprint on the Birch and Swinnerton-Dyer conjecture (OpenAI, 2026) and of its formal library, whose last step toward rank equals order of vanishing takes the existence statement 4.14(d) as a hypothesis; rests on the README's Summary and on OAI26lib RankCircuits/Analytic/HW.lean (arithmetic_of_window), opened.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the test of published mathematics for OAI26BSD and OAI26lib, both in the repository openai/math, unrefereed (the manuscript builds on that collection's arithmetic tensor geometry, its references [66], [67]). Field: number theory. Personal mathematics: the sources' author is OpenAI, no match with the pull request's author. Fit: the lowest rung cites pinned θ₁, ℘, ζ and point groups.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) The sections on places (4.11) and on jobs (4.13) need a section of DeligneWeightsAndPurity that does not exist on main and that only a roadmap much later in the merge order adds

   A reader who opens DeligneWeightsAndPurity on main finds Layer DWP.0 ending at §0.19: there is no §0.20 and no "section on cardinalities through dense subsets, isomorphisms extending two embeddings and fixed fields of automorphism groups". Yet the `*Needs:*` lines of 4.11 (line 339) and 4.13 (line 395) and the Layer 4 Dependencies (line 442) cite that section by layer and description, the routes of 4.11(a), 4.12(a) and 4.13(d) (lines 337, 367, 393) cite "§0.20, clause (v)" and "clause (vii)", Scope and ownership (line 473) says the cardinality of ℂ_p and the fixed fields are "stated by other roadmaps and cited (DeligneWeightsAndPurity §0.20)", the supplier contracts (line 543) describe the section, and the Summary (line 14) says DeligneWeightsAndPurity "supplies the isomorphisms ℂ ≅ ℂ_p". The section exists only at the head of the open pull request that adds GlobalAndLocalRegisters, as a supplier addition of that roadmap; the merge order lists EllipticCurveEnvironments at line 93 and GlobalAndLocalRegisters at line 624, so this roadmap would reach main with a prerequisite owned by nothing on main: an upward dependency, which the direction check cannot see because the citation names a roadmap that is on main. The description is also out of date: at that head the section is titled "The cardinality of `ℂ_p`, isomorphisms extending two embeddings, and fixed fields of automorphism groups", and its last commit says the general dense-subset bound was dropped.

   The dependency is not needed. What the routes use is at the pins:

   - clause (v), #ℂ_p = 𝔠: Tau Ceti `PadicComplex.separableSpace` (TauCeti/NumberTheory/Padics/Complex/Basic.lean: the algebraic numbers are a countable dense subset of ℂ_p), Mathlib `UniformSpace.secondCountable_of_separable`, Tau Ceti `TauCeti.mk_le_continuum_of_secondCountableTopology` (TauCeti/Topology/Bases.lean: a second-countable T₀ space has at most 𝔠 points), and Mathlib `continuum_le_cardinal_of_nontriviallyNormedField` (a complete nontrivially normed field has at least 𝔠 elements). I opened the three declarations; they give #ℂ_p = 𝔠 in two lines;
   - clause (vi): Tau Ceti `TauCeti.IsAlgClosed.exists_ringEquiv_extend`, which 4.11 and 4.13 already list (hypotheses ℵ₀ < #E and #E = #L, with Mathlib `Cardinal.mk_complex`);
   - clause (vii): Tau Ceti `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`, which 4.12 and 4.13 already list.

   The smallest repair: in the routes of 4.11(a) and 4.13(d) derive #ℂ_p = 𝔠 from the four declarations above; on the `*Needs:*` lines of 4.11 and 4.13 and in the Layer 4 Dependencies replace "DeligneWeightsAndPurity Layer DWP.0 (its section on …)" by those declarations; in the route of 4.12(a) drop "the case of a perfect base field of DeligneWeightsAndPurity §0.20, clause (vii)" (the Tau Ceti declaration beside it is the prerequisite); remove §0.20 from Scope and ownership and from the supplier contracts, and add the declarations under "From Tau Ceti" and "From Mathlib"; reword the Summary sentence (DeligneWeightsAndPurity §0.5, which is on main, still supplies the extension of an embedding of a countable field to an isomorphism with ℂ, its clause (ii), and that is what 4.11(a) uses once #ℂ_p = 𝔠 is known). Tested on the instance: with these declarations the route of 4.11(a) closes from main and the pins alone. The filed citation ("DeligneWeightsAndPurity §0.5 with the items (v)–(vii) added in GlobalAndLocalRegisters Part I §1", filed §§11–13, board issue 41709) is then carried as the citation of the pinned declarations that state those items; the row of the repair's filed-text table reads `corrected: R01`.

**Summary.** One finding: the sections on places and on jobs rest on a section of DeligneWeightsAndPurity that main does not have and that this package does not add; it arrives only with a roadmap far later in the merge order, and the pinned libraries already give what is used. Two small corrections and three format notes, none blocking. The mathematics of the fourteen sections, the seven Lean statements and the supplier addition was recomputed and no stated result was found false.

Source independence: 15 passages compared with 2 sources, none shared beyond technical terms of at most five consecutive words; largest share OAI26lib, 247 of 259 locators; contents compared with OAI26lib (the file list of its folder RankCircuits/EC): independent in the sense of the rule, with the fact recorded for the human reviewers that the order of the sections is the import order of those files (the dependency lines 1.3 ← 1.1, 1.2; 2.5 ← 2.4; 2.6 ← 2.5; 2.7 ← 2.6; 3.8 ← 2.4–2.7; 3.10 ← 3.8, 3.9; 4.11 ← 3.10; 4.12 ← 4.11; 4.13 ← 4.12; 4.14 ← 4.13 force all of it except the place of 3.9 and the order of 1.1 and 1.2), and that the sections are not one to one with the files (2.6 and 2.7 each merge two files, 4.11–4.14 split one, 2.4 comes from another folder).

Research link: The sections state the elliptic input of the OpenAI Math Release preprint on the Birch and Swinnerton-Dyer conjecture (OpenAI, 2026) and of its formal library, whose last step toward rank equals order of vanishing takes the existence statement 4.14(d) as a hypothesis; rests on the README's Summary and on OAI26lib RankCircuits/Analytic/HW.lean (arithmetic_of_window), opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the test of published mathematics for OAI26BSD and OAI26lib, both in the repository openai/math, unrefereed (the manuscript builds on that collection's arithmetic tensor geometry, its references [66], [67]). Field: number theory. Personal mathematics: the sources' author is OpenAI, no match with the pull request's author. Fit: the lowest rung cites pinned θ₁, ℘, ζ and point groups.

## C01 — The `*Needs:*` line of 2.4 cites the section this package adds by its layer and in words, while the rest of the README cites it as §4.5

The package writes the chord law with ζ-slope as EllipticFunctionsLiouvilleTheory §4.5, and the route of 2.4 (line 132), its Status, Scope and ownership and the supplier contracts cite that id; the `*Needs:*` line of 2.4 (line 134) and the Layer 2 Dependencies (line 232) say "EllipticFunctionsLiouvilleTheory Layer 4 (its section on the chord law with ζ-slope)". A reader of the needs line alone cannot tell that one section, not the layer, is used. Once the unit is in the supplier, write `EllipticFunctionsLiouvilleTheory §§2.1, 3.1, 4.3 and 4.5` there and in the Dependencies.

## C02 — The contract for EllipticFunctionsLiouvilleTheory §3.1 attributes to it "simple poles of residue 1 on Λ", which that section has only inside its proof route

The route of 2.4(c) (line 132) makes D = L − ζ_Λ entire because "both have simple poles of residue 1 exactly on Λ_τ ((a) and EllipticFunctionsLiouvilleTheory §3.1)", and the supplier contracts (line 520) list that as what §3.1 gives. §3.1 on main states ζ′ = −℘ off Λ and ζ(z + l) = ζ(z) + η(l) in its opening sentence; that ζ(z) − 1/z is analytic at 0 appears only in its proof route, from Tau Ceti `PeriodPair.hasSumLocallyUniformly_weierstrassZeta`. The fact is true; the citation is to a step, not to a statement. Name that Tau Ceti declaration (with `PeriodPair.weierstrassZeta_add_coe`, already listed, for the other lattice points) on the `*Needs:*` line of 2.4 and in the contract, beside §3.1.

## N01 — The docstring of `latticeMultiplier` in `Suggested.lean` says "1.2", but the multiplier μ is defined in 2.5.

## N02 — The unit added to EllipticFunctionsLiouvilleTheory carries its own **Checks.** block, while that roadmap closes each layer with one Checks block ("each layer ends with **Checks.**"); after §4.4 the layer's block already stands, so the layer would end with two. The three Checks are sound (recomputed below); merging them into the layer's block at the port would keep the supplier's form.

## N03 — The `*Needs:*` line of 2.4 still lists SpecialFunctionsTheta §§1.1 and 4.1, which the route as now written does not use (it starts from the sine product of §4.2 and the pinned `TauCeti.jacobiThetaOne_eq_mul_sin_mul_tprod_cos`); harmless, both sections exist.

## Questions for the author

- The module docstring of `Suggested.lean` says the comparison 1.3(d) is not statable because the pins have no analytic Weil pairing of a complex torus. That is so; but Tau Ceti has the algebraic Weil pairing of the n-torsion of an elliptic curve (TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/MulByInt/WeilPairing, used by TateModule/WeilPairing.lean), and ModularCurvesPartII §1.5 defines its e_N as that pairing on the torsion sections. Would "χ_n(P, Q) is Tau Ceti's Weil pairing of e(P), e(Q) for the isomorphism e of 3.10(a)" be statable? I did not open the signatures of those files far enough to say, so this is a question, not a request.

## Verified sound

**The pass, statement by statement.** Lean context: every theorem carries its binders explicitly (β and T are section variables of the namespace `ThetaData`, and both statements mention them, so neither is dropped; no instance binder is used or lost). I ran no Lean; each signature was compared with its README statement as written.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions witnesses | area, φ((1,0),(0,1/2)); χ₃; ε on (1,0),(0,1),(1,1),(2,0); slope at (2,3) on y² = x³ + 1; traces at 3, 5, 7; twist at 7 | 1, exp(πi/2) = i; area((0,1/3),(1/3,0)) = −1/9, χ₃ = e(−1/3); −1, −1, −1, 1; m = 2, 2P = (0,1); nonsingular counts 3, 6, 12 and traces 1, 0, −4, all projective points at 3: 4; y² = x³ − 1 mod 7 has 4 points, trace 4 | hold | none |
| 1.1 (a)–(d) | z = (0.7, 0.2); G₀, G₁, G₂; z/0 | norm 0.3 < 0.7; T², {0}, three points of norm 1/2; 0·(z/0) = 0 | hold | none |
| 1.2 orthogonality | A = 0; (ℤ/2)² with (−1)^(ad−bc); ℤ/3 with ω^(xy); trivial on ℤ/2 | 1; Σ_d(−1)^d·2 = 0; Σ_t ω^(2t) = 0 ≠ 3; 2 ≠ 0 | hold; both negative controls separate | none |
| 1.3 (a)–(c), `HamelProjection`, `hamelPhase`, `gridPairing`, `gridPairing_perfect` | l = (0,1), (−1,0) in the converse; general (i,j,k,l) | area(βx,(0,1)) = u, area(βx,(−1,0)) = v; exponent 2n·(kj − li)/n² gives e((jk − il)/n); χ_n^n has exponent 2(kj − li) ∈ 2ℤ | true as typed for every β (β fixes lifts of torsion points) | none |
| 1.3(d) | (a,b,c,d) = (1,0,0,1), N = 3 | ModularCurvesPartII §1.5 gives exp(−2πi/3), χ₃ gives e(−1/3) | conventions agree | none |
| 2.4(a), `normalizedTheta`, `thetaLogDeriv` | the product at general w | e(−w/2)(1 − e(w))/(−2πi) = sin(πw)/π, so the product is (sin πw/π)∏(1 − 2Qⁿcos 2πw + Q²ⁿ)/(1 − Qⁿ)²; multiplier at τ: −e(−τ/2 − w), log-derivative −2πi | holds; `jacobiThetaOne z τ` has the argument order used | none |
| 2.4(b) | (p,q) = (3,1) | 27 − 27 = 0, cubic (X − 1)(X + 1/2)² | holds | none |
| 2.4(c) with L, and the added EllipticFunctionsLiouvilleTheory §4.5 | τ = 0.3 + 1.1i; tangent z = w = 0.13 + 0.21i; chord z = 0.23 + 0.17i, w = −0.31 + 0.42i (L from the product, ℘, ℘′ from q-series, checked against ℘′² = 4℘³ − g₂℘ − g₃ to 10⁻¹²) | m = −6.022971 + 10.496729i = ℘″/℘′, half of it −3.011485 + 5.248364i; ℘(2w) − (m²/4 − 2℘(w)) = 10⁻¹⁴; chord m = −3.939023 + 4.449991i on both sides; ℘″(z) = −725.488100 − 490.408103i on both sides; ℘(z+w) = −3.033636 − 0.388940i and ℘′(z+w) = −8.831091 − 12.813941i on both sides | all four identities hold, tangent case included; the unit's three Checks are correct | none |
| §4.5 route | principal parts at 0 and −w; z ≡ w | F and G both −1/z − ℘(w)z + O(z²); residues 1 at −w in both cases of 2w; both sides of the first identity 0 at z ≡ w | route closes; not in the pins (`PeriodPair.weierstrassZeta_add`, `weierstrassP_add`, `derivWeierstrassP_add` all assume ℘(z) ≠ ℘(w)) | none |
| 2.5 definitions, `ThetaData`, `TorusBichar`, `periodCoord`, `periodCoordInv`, `gaugedFrame`, `symFrame`, `thetaSigma`, `thetaTranslate`, `latticeMultiplier`, `frameChange`, `thetaSectionSpace` | Φ(l,y); q(x+y,x+y); C(x,0); x = (0,1) trivial gauge | exponent area(l,y) − area(l,y) + area(l,βy), so Φ(l,·) = φ(l,·); q(x,x)q(y,y)λΦ; 1; exp(πiτ) | Lean bodies equal the README formulas term by term | none |
| 2.6 | ε(l+k); σ at l = (1,0), (0,1); local expression of σ; ψ identities | exponents differ by 2(ac+bc+bd); −φ(l,x) and (−e(−τ/2−c))·e(τ/2)·e(c) = −1; s·θ(τ, c(x)+t/s)·q(x,x)·e(v(x)t/s), derivative 1 at 0 and θ′(τ)·e(τ/2) = −1 = ε(0,1) at (0,1); each ψ identity reduces to φ(x,z)φ(z,x) = 1 | hold | none |
| 2.7(b), `exists_factorization` | d < 0; d = 0; d = 1; induction | g = fψ_(−z)σ^(−d−1) ∈ S(0,0) with g(z) = 0; f = f(0)φ(z,·)², z ∈ ℤ²; f = cψ_z; Σa_i = z exactly, l = 0 for d ≥ 1 | true as typed (n = 0 uses l = z) | none |
| 2.7(d), `linearEquiv_thetaSections` | l = (1,0), (0,1); z = (0,1/4), d = 1 | C(0,x+y)/C(x,y) = (q(x,x)λ(x,y))^d Φ(z,x)φ(z,x); Φ(z,l)φ(z,l) = e(−area(l,z)); factors (−1)^d e(v(z)) and (−e(−τ/2))^d e(−u(z) − dw); α = 3/4 | α = d/2 + v(z), β = d/2 − u(z); matches `TauCeti.thetaSections` (opened: Differentiable, e(α), e(β − kτ/2 − kz)) | none |
| 3.8 | scaling of 2.4(c) by s | m_T = m/(2s); x(P+Q) = m_T² − x(P) − x(Q); 6x² + 2A = 2(…)(…) + 4m_T y | holds | none |
| 3.9 | discriminant identity at three random points; (2,3), (0,1) on y² = x³ + 1 | residuals 10⁻¹¹; sums 4 = 4, 0 = 0; 3P = (−1, 0), order 6 | holds | none |
| 3.10, `xCoord`, `yCoord`, `periodicZeta`, `FitsCurve`, `shortWeierstrass`, `exists_thetaData_fitsCurve`, `FitsCurve.exists_addEquiv_point`, `ThetaModel`, `ThetaModel.periodicZeta_act` | g₂ = −4a, g₃ = −4b; b = 0 (a nonzero point with coordinates (0,0)); additivity of ζ(g·Q) − g(ζ(Q)) | −64a³ − 432b² = −16(4a³ + 27b²); the action is still determined, as g·P ≠ 0; the defect is m(gP,gQ) − g(m(P,Q)) = 0 | true as typed | none |
| 4.11, `ComplexPlace`, `ComplexPlace.absVal`, `ThetaModel.IsGoodPrime`, `MetrizedThetaModel` | quadratic law at (0,0), (0,Q), (P,P); P = 0 in the two archimedean laws | N(0) = 0, N(−Q) = N(Q), N(2P) = 4N(P); 0 ≤ 0 | fields equal the laws of (c), and the collection's `Geo` (opened) | none |
| 4.12, `ThetaBase`, `ThetaBase.rank_bound` | span argument; P = 0 in the law at ℓ | (C+1)e at distance ≥ C + 1; δ(0) = 0 < 1 | true as typed; fields equal the collection's `Base` (opened) | none |
| 4.13 | ℚ(i) at 2 and 5, general x = a + bi; ℚ(∛2) at 3; d ≥ 11¹⁰⁰ | h(x) − x = −2bi of norm ≤ 1/2 at 2, norm 1 at 5 for x = i; Aut = 1; 32d⁷ < d⁸ | holds | none |
| 4.14 | Δ for a₁ = a₂ = a₃ = 0; p = 5, 7 for y² = x³ + 1, ρ = −1 | −64a₄³ − 432a₆² ; θ₅ = π/2, 2√7·cos(θ₇ + π) = 4 = (−1/7)(−4) | (a)–(c), (e) hold; (d) equals the collection's `Existence` (opened) up to the parameter β | none |

**Counts.** Declarations read: 38 of `Suggested.lean` (7 theorems, 31 definitions and structures) and the 1 declaration of the addition. Targets read: 14 sections with all their clauses, the Conventions, the comparison with the manuscript, and the added unit. Locators verified: 247 declaration names of OAI26lib in 17 files (every name the README lists for EC/Torus, Bichar, Phase, Theta, Section, Sigma, Division, Factor, Coord, Curve, Model, Atlas, Job, Extend, Existence, RankCircuits/Place and Analytic/HW resolves in its file), and all 12 locators of OAI26BSD (§3.2 p. 24; Definitions 3.4–3.6 and Theorem 3.7 p. 25; §3.3.1.1 and Definition 3.8 p. 31; Definitions 3.9–3.10 and Lemma 3.11 p. 32; §3.3.1.5 and (3.5) p. 36; Definition 3.15 p. 37), each of the eight differences read against the text. Checks tested: 44 of the README, 7 convention witnesses, 3 of the addition; none false, none vacuous. Pinned declarations opened or located: about 60, all present (among them `Module.Projective.exists_dual_eq_one`, `AddChar.sum_eq_ite`, `PeriodPair.weierstrassP_coe`, `PeriodPair.exists_g₂_g₃_eq`, `WeierstrassCurve.Affine.Point.mapAlongHom`, `WeierstrassCurve.frobeniusTrace` with its count of all projective points, `WeierstrassCurve.frobeniusTrace_quadraticTwistOf_zero_neg_div_four`).

**Supplier citations of the `*Needs:*` lines.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | ModularCurvesPartII §1.5 | yes, main | yes | e_N((aω₁+bω₂)/N, (cω₁+dω₂)/N) = exp(−2πi(ad−bc)/N), Im(ω₂/ω₁) > 0 |
| 2.4 | SpecialFunctionsTheta §§1.1, 1.2, 1.3, 4.1 and 4.2 | yes, main | yes | 1.1 and 4.1 not used by the route (N03) |
| 2.4 | EllipticFunctionsLiouvilleTheory §§2.1, 3.1 and 4.3 | yes, main | 2.1 and 4.3 yes; 3.1 in its route only | C02 |
| 2.4 | EllipticFunctionsLiouvilleTheory Layer 4 (its section on the chord law with ζ-slope) | the unit this package adds as §4.5; main's Layer 4 ends at §4.4, so the id is free | yes | C01 |
| 2.4 | ModularForms §10D | yes, main | yes | uniformisation, every curve over ℂ is some E_(Λ_z) |
| 2.4 | ModularCurvesPartII §§1.1 and 1.3 | yes, main | yes | |
| 2.7 | EllipticFunctionsLiouvilleTheory §2.1 | yes, main | yes | |
| 4.11 | DeligneWeightsAndPurity §0.5 | yes, main | yes, clause (ii) | |
| 4.11 | DeligneWeightsAndPurity Layer DWP.0 (its section on cardinalities …) | no: not on main, not added here | — | R01 |
| 4.13 | DeligneWeightsAndPurity §0.5 | yes, main | yes | |
| 4.13 | DeligneWeightsAndPurity Layer DWP.0 (the same section) | no | — | R01 |
| 4.14 | EllipticCurves Layer 3 | yes, main | yes | the Hasse bound |

**The supplier addition.** One unit, EllipticFunctionsLiouvilleTheory §4.5, at the end of Layer 4 after §4.4: the id is the next free one, the statement is for every lattice and not shaped by this roadmap, no roadmap and neither pinned library states the tangent case or the identity for ℘″, it has no source line and its derivation from §§2.1, 3.1, 4.3 is written and checked above, no record line, no gap. Its Lean declaration matches the unit.

**Prose names of other roadmaps.** RankAndOrderOfVanishing §5.3 exists at the head of its open pull request (earlier in the merge order); the seven consumers and the two further parts are packages on the board; SpecialFunctionsLame §5.1, SpecialFunctionsTheta §1.5, ModularCurvesPartII §1.4a and HeightsRationalPointsAndObstructions §§0.19, 0.23, 0.24 exist on main and are used for comparison only (the sign (−1)^(a+b+ab) and the spaces V^{a,b}_N were read and agree).

**Headline theorems and padding.** The four headline groups of the Summary are stated (seven theorems); the two not stated (1.3(d), 4.14(d)) are named in the module docstring with the reason. No declaration is padding: none follows from one library lemma, and every definition is used by a stated theorem or by a structure one of them quantifies over.

**Policy.** No `set_option`, no `lemma`, no sorry'd data, no pull-request number or machine path in the README, the Lean file or the unit; the pull request changes only the package folder (README, Suggested.lean, additions, metadata, sources, report).

Direction check:

```
depcheck: 154 roadmaps, 797 edges, 0 problem(s)
```

Section check:

```
sections: 0 finding(s) against bd054d837317 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Neither sees R01: the direction check reads the roadmap named, which is on main, and the needs lines name the missing section by layer and in words.

Filed text: 19 sections compared (the scope paragraph, statuses, owned elsewhere, notation, §§1–15, why it matters, known sources); departures: none. The auxiliary torsion point as a datum of a job and the Hamel projection as a parameter state the filed statements for every admissible choice, and the Conventions and the locator note of 4.13 say that the collection's objects are the case of one choice; the filed citation of the items (v)–(vii) follows that text to where it now stands, and its direction of supply is R01.

## Not verifiable

- OAI26lib TR/Theta.lean, TR/Weierstrass.lean, TR/Fay.lean, TR/Upper.lean and EC/Monomial.lean were not opened; 2.4 names them as locators without declaration names, and its statements were checked against Tau Ceti and by computation instead.
- No Lean was run. Elaboration of `Suggested.lean` and of the supplier's file with the added declaration rests on the package's own report, which records seven `sorry` warnings and no other message.
- The existence statement 4.14(d) has no route; I checked only that it is the collection's proposition and that no degenerate case (r = 0, the empty family) makes it trivially false.
- That the collection's Lean proves each T1 statement: the declarations were located by name, a sample of statements was read (Atlas, Theta, Phase, Place, Model.auto_zeta, Existence, arithmetic_of_window), nothing was built.

## Source issues

- none

## For the human reviewers

- Licence: the structures `ThetaModel`, `MetrizedThetaModel` and `ThetaBase` of `Suggested.lean` follow `Model`, `Geo` and `Base` of openai/math, lean/OAI/NumberTheory/RankCircuits/EC/Atlas.lean, field for field under other names; repository licence Apache-2.0, files without copyright line.
- Arrangement: the order of sections 1.1–4.14 is the import order of the files of that folder (Torus, Bichar, Phase, Theta, Section and Sigma, Division and Factor, Coord, Curve, Model, Atlas, Job); the filed text fixes this numbering, and the dependency lines force it except for 3.9.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3fd6214413b2954339ec29f660f4e2475d8073b9", "job": "RT-EllipticCurveEnvironments~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x67"} -->
