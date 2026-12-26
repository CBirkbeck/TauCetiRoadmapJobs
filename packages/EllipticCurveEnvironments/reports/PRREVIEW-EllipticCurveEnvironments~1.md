# Review of EllipticCurveEnvironments (pull request #9292 at ba56543)
**Verdict:** accepted

**Summary.** Accepted: no finding. The fourteen sections, the eight theorems of `Suggested.lean` and the supplier addition EllipticFunctionsLiouvilleTheory §4.5 were recomputed and nothing in them is false. That includes the sign of the grid Weil pairing against Tau Ceti's convention τ_S^*g_T/g_T, the factorisation and theta-function comparison of 2.7, and the numerical Checks of §4.5. There are two small corrections: a status sentence in the Conventions overlooks the computed formula of 1.3(c), and the supplier's consumer list has no entry for this roadmap. There is also one format note. A licence question about reuse of the collection's Lean structures is left for the human reviewers.

## C01 — The Conventions say every T1 statement outside 2.4 and the "argued here" clauses restates a declaration of the collection, but the formula of 1.3(c) does not

A reader who goes by the Conventions (line 29, "outside 2.4 and the clauses marked *argued here*, a T1 statement restates a declaration of the files at its locator") will look in the collection's Lean for χ_n([(i/n, j/n)], [(k/n, l/n)]) = e((jk − il)/n) and not find it. OAI26lib EC/Phase.lean states only `Grid.chi`, `chi_def`, `chi_eq`, `chi_self`, `chi_swap`, `chi_pow` and `perfect` about the pairing, and the Locators line of 1.3 (line 100) itself says "the formula of (c) is computed here from the definitions". The formula is true (computed in the table below for every choice of representatives), and the filed text's paragraph on statuses (board issue 41709) makes this exception explicitly ("the explicit formula of §3(c)"). Add "and the formula of 1.3(c)" to the exception on line 29.

## C02 — The supplier addition adds no entry for this roadmap to EllipticFunctionsLiouvilleTheory's Downstream consumers

The new §4.5 of EllipticFunctionsLiouvilleTheory states the chord law with ζ-slope for this roadmap alone, but its `## Downstream consumers` still lists only SpecialFunctionsJacobiElliptic, ModularCurvesPartII and SpecialFunctionsLame. A reader of that roadmap therefore cannot see who uses §4.5. The rule on supplier additions allows one line there. A possible wording is "EllipticCurveEnvironments 2.4(c) uses §4.5, with §§2.1, 3.1 and 4.3, for the chord law of its coordinates on the real torus; its 2.7(b) uses §2.1."

## N01 — Mathlib already has the 2-torus

1.1 builds T² as `UnitAddCircle × UnitAddCircle` (`RealTorus`). Mathlib has `UnitAddTorus (Fin 2)` (`Mathlib/Analysis/Fourier/AddCircleMulti.lean`), which also carries the sup norm. The product is a reasonable choice, since it is the collection's `Pt`. A clause in the Conventions saying so would spare a reader the search.

## Verified sound

**Adversarial pass** (one row per sampled target, per headline theorem and per target a remark touches).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 | n = 0, 1, 2; z = (0.7, 0.2) | G₀ = T², G₁ = {0}; nonzero points of G₂ have norm 1/2, so 2·\|P\| = 1; \|[z]\| = 0.3 < 0.7 | true; n ≥ 1 needed | none |
| 1.2 | A = {0}; (ℤ/2)² with (−1)^(ad−bc); ℤ/3 with ω^(xy); trivial form on ℤ/2 | Σ_(c,d)(−1)^d = 0; Σ_t ω^(2t) = 0 ≠ 3; trivial: Σ_y = 2 ≠ 0 | true; alternation and nondegeneracy both needed | none |
| 1.3(a)–(c), `gridPairing_perfect` | n = 1, 3; lifts shifted by ℤ²; (√2, 0) | χ₃([(1/3,0)],[(0,1/3)]) = exp(6πi·(−1/9)) = e(−1/3); n·area of shifted lifts ≡ (kj − li)/n mod ℤ | true for every β, all integer i, j, k, l | none |
| 1.3(d), `gridPairing_eq_weilPairing` | S = μ/n, T = λ/n; g_T = e^(η(λ)z)σ_(Λ/n)(z − λ/n²)/σ_(Λ/n)(z) | Translation is f ↦ f(X + P); e_n = exp((η(λ)μ − η(μ)λ)/n); Legendre η(1)τ − η(τ) = 2πi gives e((jk − il)/n) | equals χ_n, same order of arguments | none |
| 2.4(a) | τ = 0.3 + 1.1i, w = 0.21 − 0.13i | q-product = θ₁(πw)/(πθ₁′(0)) = 0.21205 − 0.10535i; θ(w + τ) and −e(−τ/2 − w)θ(w) both 3.02839 + 1.34710i | true | none |
| 2.4(c), EllipticFunctionsLiouvilleTheory §4.5 | z = w = 0.13 + 0.21i; z = 0.23 + 0.17i, w = −0.31 + 0.42i | m = −6.02297 + 10.49673i = ℘″/℘′; ℘″(z) = −725.48810 − 490.40810i on both sides; principal parts at 0 and −w agree | true; Checks reproduced | none |
| 2.5 | x = (0, 1), trivial gauge; l ∈ ℤ² | q(x, x) = e^(πiτ), \|q\| = e^(−π Im τ); exponent of Φ(l, y) reduces to area(βl, βy) | true | none |
| 2.6, multiplier of σ | x = (1/4, 1/8), s = 1.3 − 0.4i, l = (1,0), (0,1), (1,1), (2,−1) | σ(l + x) = ε(l)φ(l, x)σ(x), e.g. l = (1,0): −0.32066 − 0.18338i on both sides | true | none |
| 2.7(b), `exists_factorization` | d = 0 with [z] ≠ 0; d = 0 with z ∈ ℤ²; d = 1 | f = 0; f = f(0)φ(z, ·)², empty product, l = z; f = cψ_z | true; matches EC/Factor.lean `Sec.factor` | none |
| 2.7(d), `linearEquiv_thetaSections` | d = 1, z = 0; d = 1, z = (0, 1/4) | σ ↦ sθ, α = β = 1/2; image of ψ_z is sθ(w + c(z))q(z,z)e(v(z)w): α = 1/2 + v(z) = 3/4, β = 1/2 − u(z) | matches `TauCeti.thetaSections` laws | none |
| 3.8 | P + Q = 0; 2P = 0; m = m₀/(2s) | m = 0; ζ = 0 on G₂; x(P+Q) = (m₀/2s)² − x(P) − x(Q); 3x² + A = 2ym | true | none |
| 3.9 | y² = x³ + 1 over ℚ and 𝔽₃ | 2P = (0,1), 3P = (−1,0), order 6; xu + uX + Xx = 4; over 𝔽₃ discriminant ≡ −a³ = 0 | true | none |
| 3.10(a)(b), `exists_thetaData_fitsCurve`, `FitsCurve.exists_addEquiv_point` | (a, b) = (0, 1) | g₂³ − 27g₃² = −64a³ − 432b² = −432; on sΛ_τ, (℘′/2)² = ℘³ + a℘ + b | true; gauge and β do not enter | none |
| 3.10(d), `periodicZeta_act` | P = 0; 2-torsion P; general torsion | ζ(0) = 0 (L(0) = 1/0 = 0); Q ↦ ζ(gQ) − g(ζ(Q)) additive by m(gP, gQ) = g(m(P,Q)), killed by n | true at torsion points only | none |
| 4.11 | y² = x³ + 1 at p = 3, 5, 7 | tr(5) = 0, tr(7) = 8 − 12 = −4, tr(3) = 4 − 3 = 1 against full count 0 | true | none |
| 4.12(a), `rank_bound` | r = 1, 2; cyclic Γ | C-density forces ν(Γ) to span ℝ^r; a cyclic Γ leaves far points when r = 2 | true | none |
| 4.13 | ℚ(i) at 2 and 5; ℚ(∛2) at 3 | ‖−2e(i)‖ = 1/2 in ℂ₂, 1 in ℂ₅; Aut(ℚ(∛2)/ℚ) = 1 while 3 ramifies | true; the Galois hypothesis is needed | none |
| 4.14 | y² = x³ + 1, ρ = −1, p = 5, 7; Δ | x³ − 1 mod 7 has 4 points, trace 4 = (−1/7)(−4); θ₅ = π/2; Δ = −16·27 = −432 | true | none |

**Supplier citations of the sections.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | ModularCurvesPartII §1.5 | yes, main | yes: e_N((aω₁+bω₂)/N, (cω₁+dω₂)/N) = exp(−2πi(ad−bc)/N) for Tau Ceti's pairing, Im(ω₂/ω₁) > 0 | used at (1, τ) |
| 2.4 | SpecialFunctionsTheta §1.1 | yes, main | yes: θ₁ and its series | |
| 2.4 | SpecialFunctionsTheta §1.2 | yes, main | yes: θ₁ odd | |
| 2.4 | SpecialFunctionsTheta §1.3 | yes, main | yes: θ₁(z + (m+nτ)π) = (−1)^(m+n)q^(−n²)e^(−2inz)θ₁(z) | |
| 2.4 | SpecialFunctionsTheta §4.1 | yes, main | yes: triple product, the input of §4.2 | |
| 2.4 | SpecialFunctionsTheta §4.2 | yes, main | yes: sine product, simple zeros at (m+nτ)π, θ₁′(0) ≠ 0 | |
| 2.4 | EllipticFunctionsLiouvilleTheory §2.1 | yes, main | yes: entire with every lattice period ⇒ constant | |
| 2.4 | EllipticFunctionsLiouvilleTheory §3.1 | yes, main | yes: ζ′ = −℘, ζ(z + l) = ζ(z) + η(l) | poles from the Tau Ceti declaration |
| 2.4 | EllipticFunctionsLiouvilleTheory §4.3 | yes, main | yes: addition theorems where ℘(z) ≠ ℘(w) | |
| 2.4 | EllipticFunctionsLiouvilleTheory §4.5 | yes, added at this head | yes: four identities for z, w, z+w ∉ Λ | route and Checks recomputed |
| 2.4 | ModularForms §10D | yes, main | yes: uniformisation, every E/ℂ ≅ E_(Λ_z), homogeneity | |
| 2.4 | ModularCurvesPartII §1.1 | yes, main | yes: a₄ = −g₂/4, a₆ = −g₃/4, Δ ≠ 0, group law | |
| 2.4 | ModularCurvesPartII §1.3 | yes, main | yes: g₂(uΛ) = u⁻⁴g₂(Λ), g₃(uΛ) = u⁻⁶g₃(Λ) | |
| 2.7 | EllipticFunctionsLiouvilleTheory §2.1 | yes, main | yes | |
| 4.11 | DeligneWeightsAndPurity §0.5 | yes, main | yes: (ii), E algebraically closed, char 0, #E = 𝔠 | #ℂ_p = 𝔠 from pinned declarations |
| 4.13 | DeligneWeightsAndPurity §0.5 | yes, main | yes: (ii) at E = ℂ and E = ℂ_p | |
| 4.14 | EllipticCurves Layer 3 | yes, main | yes: Hasse bound, with Tau Ceti `hasse_bound` | layer has no numbered sections |

Downstream use: existence statement 4.14(d) (filed headline; consumed by EllipticCurveEnvironmentsPartIII and by the collection's proof of RankAndOrderOfVanishing §5.3), 6 clauses: β → 1.3(a); admissible W → 4.14(c), Mathlib `WeierstrassCurve.Δ`; independent P₁…P_r in W(ℚ) → Mathlib `WeierstrassCurve.map`, `Affine.Point`, `LinearIndependent`; environment → 4.13(c) (4.12, 4.11(a)(c), 3.10(c), 4.13(a)(b), 2.5, 1.3(b)); matching → 4.14(a)(b), 4.11(b), Mathlib `Real.arccos`; in Lean → not stated (T3 and β-dependent), as the module docstring says, every carrier being definable.
Downstream use: metrized theta model 4.11(c) (EllipticCurveEnvironmentsPartII builds one over every theta model), 5 clauses: theta model → 3.10(c) `ThetaModel`; places → 4.11(a) `ComplexPlace`, Mathlib `PadicComplex`; σ and x → 2.5 `thetaSigma`, `xCoord`; g·P → `ThetaModel.act`; norm of T² → Mathlib product norm; Lean → `MetrizedThetaModel`.
Downstream use: theta model of y² = x³ + ax + b 3.10(a)(b) (EllipticCurveTorsorPoints, PreparationAtComplexPlaces), 4 clauses: theta data → 2.5 `ThetaData`; fitting → 3.10(a) `FitsCurve` with Tau Ceti `UpperHalfPlane.periodPair`; point group → Mathlib `Affine.Point` of `shortWeierstrass`; Lean → `exists_thetaData_fitsCurve`, `ThetaData.FitsCurve.exists_addEquiv_point`.

- Source locators: OAI26BSD, 11 locators of "Relation to the manuscript" against the text and its printed pages 24–37 (OAI26BSD lines 1130, 1155–1180, 1202, 1457–1461, 1501, 1525, 1534, 1701–1722, 1793), all correct. OAI26lib: 19 files fetched at commit 25d68c0, and every declaration name of the 14 Locators lines was found. Atlas, Phase, Theta, Torus, Factor, Curve, Model, TR/Theta, HW and Existence were read against 1.1–1.3, 2.4–2.5, 2.7, 3.9–3.10 and 4.11–4.14.
- Library: 25 Mathlib and 43 Tau Ceti declarations elaborated by `#check` at the pins. The statements of `weilPairing`, `translation`, `thetaSections`, `quadraticTwistOf`, `exists_ringEquiv_extend`, `mem_range_algebraMap_iff_fixed`, `frobeniusTrace_quadraticTwistOf_zero_neg_div_four` and `exists_g₂_g₃_eq` were read with their hypotheses.
- Cross-roadmap citations: 17 on needs lines (table above) and 6 in prose (SpecialFunctionsTheta §1.5, EllipticFunctionsLiouvilleTheory §3.2, ModularCurvesPartII §1.4a, SpecialFunctionsLame §5.1, HeightsRationalPointsAndObstructions §§0.19, 0.23–0.24, RankAndOrderOfVanishing §5.3 at its open head) resolved. The named consumers exist as board packages.
- Automatic checks: every check of the gate is 0, OK. Dependency check: `depcheck: 156 roadmaps, 811 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 19d1e784e0d3`.
- Elaboration: `Suggested.lean` gives 8 warnings, all `sorry`. EllipticFunctionsLiouvilleTheory's `Suggested.lean` elaborates, and the added `weierstrassZeta_chord_law` (line 402) warns only of `sorry`. `#check @name` of the 8 theorems was compared with the README: β, T and every hypothesis are explicit, and none was lost.
- One-tactic probe, by reading: none of the 8 theorems closes by `simp`, `rfl` or one library lemma. Each needs uniformisation, factorisation, Legendre's relation or density.
- Filed text: 20 sections compared (scope, statuses, owned elsewhere, notation, §§1–15, why it matters, known sources; board issue 41709); departures: none. The earlier corrections for the items filed under GlobalAndLocalRegisters (owned elsewhere, §§11–13) were checked against their finding and hold. Additions reviewed: 3.9(f), the extra clauses of 4.11(d), the Lean theorems, the Checks and §4.5.
- Supplier addition: §4.5 sits at the end of Layer 4, takes the next free id, is in the supplier's style, has no record line, and derives its route from §§2.1, 3.1, 4.3. Tau Ceti has no tangent-case statement (only `weierstrassZeta_add`, which needs ℘(z) ≠ ℘(w)), so §4.5 does not duplicate the library.

Overlap check: read EllipticFunctionsLiouvilleTheory, SpecialFunctionsJacobiElliptic, ImaginaryQuadraticClassNumber, RankAndOrderOfVanishing, SpecialFunctionsLame and ThetaFunctionsAndUnitsOfCMLattices. Shared objects: ζ and the ζ-slope chord law (owner EllipticFunctionsLiouvilleTheory, §4.5 added here and cited); oddness of ζ (Tau Ceti `PeriodPair.weierstrassZeta_neg`, SpecialFunctionsLame §5.1 named); the arithmetic joint statement (owner RankAndOrderOfVanishing §5.3, named only as a consumer). The reduced theta function of ThetaFunctionsAndUnitsOfCMLattices is another normalisation on CM lattices. Nothing else is shared.

Source independence: 20 passages compared with 2 sources: OAI26BSD at its 11 locators, and OAI26lib's docstrings and structures in Phase, Theta, Model and Atlas against 1.3, 2.5, 3.10, 4.11–4.14 and the Lean docstrings. The longest shared run is a technical phrase of five words ("of small relative rank and", OAI26BSD line 1135). Largest share: OAI26lib, 16 of 27 locator citations. Contents compared with OAI26lib's EC file list: the sections follow its import order, which the needs lines force (1.3 on 1.1–1.2, 2.5 on 2.4, 2.6 on 2.5, 2.7 on 2.6, 3.8 on 2.7, 3.10 on 3.8–3.9, then 4.11–4.14 in a chain). Torus, Bichar and Phase meet 1.1–1.3; the other files are merged (Section with Sigma, Division with Factor) or split (Atlas over 4.11–4.14). Result: independent.

Research link: the existence statement 4.14(d) is the hypothesis `EC.Existence` of `arithmetic_of_window` in OpenAI's formal library (OAI26lib, 2026, RankCircuits/Analytic/HW.lean, read). That theorem gives the arithmetic joint statement behind OpenAI's BSD rank theorem (OAI26BSD, 2026, abstract), and Layers 1–3 are its presentation of E(ℂ) on (ℝ/ℤ)². This rests on the sources read and on the README.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”) meets the tests of published mathematics, personal mathematics and fit: theta data, theta models, bases, environments and the existence statement are carried by OAI26lib (openai/math, RankCircuits/EC), part of the BSD work built on its arithmetic tensor geometry (OAI26BSD references [66], [67]). Field: number theory. The sources' author is OpenAI; none of them is the pull request's author.

## Not verifiable

- Whether OAI26lib's `existence` (EC/Existence.lean) and `arithmetic_of_window` compile without `sorry`: the collection was read as text and not built.
- Whether the open pull request #6810 (which also changes EllipticFunctionsLiouvilleTheory) conflicts textually with the §4.5 addition: its head was not available here. No other open pull request is known to add a section to that roadmap's Layer 4.

## Source issues

- none

## For the human reviewers

- Licence: OAI26lib is Apache-2.0, according to the filed licence paragraph and the manifest. `ThetaModel`, `MetrizedThetaModel` and `ThetaBase` in `Suggested.lean` reproduce, with renamed fields, the fields and their order of `Model`, `Geo` and `Base` in lean/OAI/NumberTheory/RankCircuits/EC/Atlas.lean. Whether an attribution notice is owed is for you to decide.
