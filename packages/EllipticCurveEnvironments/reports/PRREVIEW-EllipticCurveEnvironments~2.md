# Review of EllipticCurveEnvironments (pull request #9292 at ba56543)
**Verdict:** accepted

**Summary.** Accepted: no finding. This is a second, independent pass over the same head as the previous review, which had no findings to repair. The fourteen sections, the eight theorems of `Suggested.lean` and the supplier addition EllipticFunctionsLiouvilleTheory §4.5 were recomputed (the sign and argument order of the grid Weil pairing against Tau Ceti's τ_S^*g_T/g_T, the multiplier of σ, the characteristics in 2.7(d), the chord law with its numerical Checks, the trace examples), and every statement held. The two small corrections and the format note of the previous review still stand, since the text has not changed; none blocks. A licence question on the reuse of the collection's Lean structures is left for the human reviewers.

## C01 — The Conventions say every T1 statement outside 2.4 and the "argued here" clauses restates a declaration of the collection, but the formula of 1.3(c) does not

Raised in the previous review; the text is unchanged. A reader who trusts the Conventions (line 29, "outside 2.4 and the clauses marked *argued here*, a T1 statement restates a declaration of the files at its locator") will look in the collection's Lean for χ_n([(i/n, j/n)], [(k/n, l/n)]) = e((jk − il)/n) and not find it: OAI26lib EC/Phase.lean has `Grid.chi`, `chi_def`, `chi_eq`, `chi_self`, `chi_swap`, `chi_pow` and `perfect` about the pairing and nothing else, and the Locators line of 1.3 (line 100) itself says the formula "is computed here from the definitions". The formula is true (table below), and the filed paragraph on statuses (board issue 41709) lists it as an exception. Add "and the formula of 1.3(c)" to the exception on line 29.

## C02 — The supplier addition adds no entry for this roadmap to EllipticFunctionsLiouvilleTheory's Downstream consumers

Raised in the previous review; the text is unchanged. The new §4.5 of EllipticFunctionsLiouvilleTheory is used by this roadmap alone, but that roadmap's `## Downstream consumers` still lists only SpecialFunctionsJacobiElliptic, ModularCurvesPartII and SpecialFunctionsLame, so its reader cannot see who uses §4.5. One line there would do, for instance: "EllipticCurveEnvironments 2.4(c) uses §4.5, with §§2.1, 3.1 and 4.3, for the chord law of its coordinates on the real torus; its 2.7(b) uses §2.1."

## N01 — Mathlib already has the 2-torus

1.1 builds T² as `UnitAddCircle × UnitAddCircle` (`RealTorus`), while Mathlib has `UnitAddTorus (Fin 2)` (`Mathlib/Analysis/Fourier/AddCircleMulti.lean`). The product is the collection's `Pt` and carries the sup norm the laws of 4.11(c) use, so the choice is reasonable; a clause in the Conventions saying so would spare a reader the search.

## Verified sound

**Adversarial pass** (one row per sampled target, per headline theorem and per target a remark touches).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 | n = 0, 1, 2; z = (0.7, 0.2); z/0 | G₀ = T², G₁ = {0}; nonzero points of G₂ have norm 1/2, 2·\|P\| = 1; \|[z]\| = 0.3 < 0.7; z/(0·m) = 0 = (z/m)/0 | true; n ≥ 1 needed in (b) | none |
| 1.2 | A = {0}; (ℤ/2)², (−1)^(ad−bc); ℤ/3, ω^(xy); trivial form on ℤ/2; char M dividing #A | sums 1; Σ(−1)^d = 0; Σω^(2t) = 0 ≠ 3; 2 ≠ 0; #A = 0 in M and both sides 0 | true; both halves of "perfect" needed | none |
| 1.3(a)–(c), `gridPairing_perfect` | n = 1, 3; lifts moved by ℤ²; l = (0,1), (−1,0); (√2, 0) | n·area((k/n,l/n),(i/n,j/n)) = (kj − li)/n; shift factor φ(nw, l)² = exp(2πi·integer) = 1; areas u(βx), v(βx) ∈ ℤ; χ₃ = e(−1/3) | true for every β and all integers i, j, k, l | none |
| 1.3(d), `gridPairing_eq_weilPairing` | S = μ/n, T = λ/n, g_T = e^(η(λ)z)σ(nz − t)/σ(nz); basis (1, τ) | (η(λ)μ − η(μ)λ)/n = −2πi(ad − bc)/n by Legendre; (a,b,c,d) = (i,j,k,l) gives e((jk − il)/n) | equals χ_n, same argument order; S n-torsion forces P ∈ G_n | none |
| 2.4(a) | τ = 0.3 + 1.1i, w = 0.21 − 0.13i | product = 0.21205 − 0.10535i; θ(w + τ) and −e(−τ/2 − w)θ(w) both 3.02839 + 1.34710i; θ(w+1) + θ(w) = 0; θ′(0) = 1.00000 | true | none |
| 2.4(c), supplier §4.5 | z = w = 0.13 + 0.21i; z = 0.23 + 0.17i, w = −0.31 + 0.42i; Laurent at 0 and −w | m = ℘″/℘′ = −6.02297 + 10.49673i (half: −3.01149 + 5.24836i); m = −3.93902 + 4.44999i both ways; ℘″(z) = −725.48810 − 490.40810i both sides; F, G = −1/z − ℘(w)z + O(z²), residue 1 at −w | true; all three Checks reproduced | none |
| 2.5 | l ∈ ℤ²; x = (0,1), trivial gauge | exponent of Φ(l, y) reduces to πi·area(l, βy); q(l,l) = exp(πi·v(l)c(l)); \|q(x,x)\| = e^(−π Im τ) | true | none |
| 2.6 | l = (1,0), (0,1); ε(l + k) | σ(l + x)/σ(x) = −φ(l,x) in both cases (the factors e(−τ/2 − c)·e(τ/2)·e(c) cancel); exponent difference 2(ac + bc + bd); D_(1,0)σ(0,1) = −e(−τ/2)·e(τ/2) = −1 = ε(0,1) | true | none |
| 2.7(b), `exists_factorization` | d < 0; d = 0, [z] ≠ 0; d = 0, z ∈ ℤ²; d = 1 | f = 0; f = 0; f = f(0)φ(z,·)², n = 0, l = z; f = cψ_z | true; agrees with EC/Factor.lean `Sec.factor` | none |
| 2.7(d), `linearEquiv_thetaSections` | l = (1,0), (0,1); d = 0; d = 1, z = (0, 1/4) | Φ(z,l)φ(z,l) = e(−area(l,z)); g(w+1) = (−1)^d e(v(z))g; g(w+τ) = e(d/2 − dτ/2 − dw − u(z))g; α = 3/4; d = 0 target is 0 unless α, β ∈ ℤ | matches `TauCeti.thetaSections` k τ α β | none |
| 3.8 | P + Q = 0; 2P = 0; scaling by s | m_τ/(2s) = m; x(P+Q) = (m_τ²/4 − ℘ − ℘)/s² = m² − x(P) − x(Q); (6℘² − g₂/2)/(2s⁴) = 3x² + A = m·2y; ζ = 0 on G₂ | true | none |
| 3.9 | y² = x³ + 1 over ℚ, 𝔽₃; random integer triples in the identity of (a) | 2(2,3) = (0,1), 3P = (−1,0); xu + uX + Xx = 4, xuX = 0; identity holds on three random (x, a, y²); over 𝔽₃ −16·4a³ = −a³ | true | none |
| 3.10(a)(b), `exists_thetaData_fitsCurve`, `FitsCurve.exists_addEquiv_point` | (a, b) = (0, 1) | g₂³ − 27g₃² = −64a³ − 432b² = −432; y² = x³ − (g₂/4s⁴)x − g₃/(4s⁶) | true; gauge and β do not enter | none |
| 3.10(d), `ThetaModel.periodicZeta_act` | P = 0; 2-torsion; general torsion | ζ(0) = 0; ζ = 0 on G₂; Q ↦ ζ(gQ) − g(ζ(Q)) additive into ℂ from m(gP,gQ) = g(m(P,Q)) | true at torsion points only, as stated | none |
| 4.11 | y² = x³ + 1 at p = 3, 5, 7; lifts of [z] | counts 3, 6, 12 give tr = 1, 0, −4 (full count at 3: 4, giving 0); \|μ(l,z)\|_w = 1 | true | none |
| 4.12(a), `ThetaBase.rank_bound` | r = 1, 2; cyclic Γ | (C+1)e orthogonal to span is at distance C + 1 > C; cyclic Γ fails density for r = 2 | true | none |
| 4.13 | ℚ(i) at 2, 5; ℚ(∛2) at 3; n·b_J ∈ main | ‖−2e(i)‖ = 1/2, 1; Aut = 1 with disc −108; d⁸ ∣ 32d⁴n with d odd forces d⁴ ∣ n, impossible for \|n\| ≤ d³ | true; Galois hypothesis needed | none |
| 4.14 | y² = x³ ± 1 at p = 7, ρ = −1; p = 5; Δ | x³ − 1 has 3 affine points mod 7, trace 4 = (−1/7)(−4); θ₅ = π/2; Δ = −8(2a₄)³ − 27(4a₆)² = −432 | true | none |

**Supplier citations of the sections.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | ModularCurvesPartII §1.5 | yes, main | yes: e_N((aω₁+bω₂)/N, (cω₁+dω₂)/N) = exp(−2πi(ad−bc)/N) for Tau Ceti's pairing, Im(ω₂/ω₁) > 0 | used at (1, τ) |
| 2.4 | SpecialFunctionsTheta §1.1 | yes, main | yes: θ₁ and its series | |
| 2.4 | SpecialFunctionsTheta §1.2 | yes, main | yes: holomorphy and parity | |
| 2.4 | SpecialFunctionsTheta §1.3 | yes, main | yes: θ₁(z + (m+nτ)π) = (−1)^(m+n)q^(−n²)e^(−2inz)θ₁(z) | |
| 2.4 | SpecialFunctionsTheta §4.1 | yes, main | yes: triple product, input of §4.2 | |
| 2.4 | SpecialFunctionsTheta §4.2 | yes, main | yes: product with prefactor 2q^(1/4) sin z, zeros (m+nτ)π, simple | |
| 2.4 | EllipticFunctionsLiouvilleTheory §2.1 | yes, main | yes: entire with every lattice period is constant | |
| 2.4 | EllipticFunctionsLiouvilleTheory §3.1 | yes, main | yes: ζ′ = −℘, ζ(z + l) = ζ(z) + η(l) | poles from the Tau Ceti declaration |
| 2.4 | EllipticFunctionsLiouvilleTheory §4.3 | yes, main | yes: addition theorems where ℘(z) ≠ ℘(w) | |
| 2.4 | EllipticFunctionsLiouvilleTheory §4.5 | yes, added at this head | yes: four identities for z, w, z+w ∉ Λ | route and Checks recomputed |
| 2.4 | ModularForms §10D | yes, main | yes: uniformisation; every E/ℂ ≅ E_(Λ_z) | |
| 2.4 | ModularCurvesPartII §1.1 | yes, main | yes: a₄ = −g₂/4, a₆ = −g₃/4, Δ ≠ 0, group law | |
| 2.4 | ModularCurvesPartII §1.3 | yes, main | yes: g₂(uΛ) = u⁻⁴g₂(Λ), g₃(uΛ) = u⁻⁶g₃(Λ) | |
| 2.7 | EllipticFunctionsLiouvilleTheory §2.1 | yes, main | yes | |
| 4.11 | DeligneWeightsAndPurity §0.5 | yes, main | yes: (ii), E algebraically closed with #E = 𝔠 | #ℂ_p = 𝔠 from pinned declarations |
| 4.13 | DeligneWeightsAndPurity §0.5 | yes, main | yes: (ii) at E = ℂ and E = ℂ_p | |
| 4.14 | EllipticCurves Layer 3 | yes, main | yes: the Hasse bound | layer has no numbered sections |

Downstream use: existence statement 4.14(d) (filed headline; hypothesis of EllipticCurveEnvironmentsPartIII and of OAI26lib `arithmetic_of_window`), 6 clauses: β → 1.3(a); admissible W → 4.14(c), Mathlib `WeierstrassCurve.Δ`; independent family in W(ℚ) → Mathlib `WeierstrassCurve.map`, `Affine.Point`, `LinearIndependent`; environment → 4.13(c) over 4.12, 4.11(c), 3.10(c), 4.13(a)(b); matching → 4.14(a)(b), 4.11(b), Mathlib `Real.arccos`; in Lean → not stated, as the module docstring says (a proposition the roadmap does not prove).
Downstream use: metrized theta model 4.11(c) (EllipticCurveEnvironmentsPartII constructs one over every theta model), 5 clauses: theta model → `ThetaModel`; places → `ComplexPlace`, Mathlib `PadicComplex`; σ and x → `ThetaData.thetaSigma`, `ThetaData.xCoord`; g·P → field `act`; norm of T² → Mathlib's product norm; in Lean → `MetrizedThetaModel`.
Downstream use: theta model of y² = x³ + ax + b, 3.10(a)(b) (EllipticCurveTorsorPoints, PreparationAtComplexPlaces), 4 clauses: theta data → `ThetaData`; fitting → `ThetaData.FitsCurve` with Tau Ceti `UpperHalfPlane.periodPair`; point group → Mathlib `Affine.Point` of `shortWeierstrass`; in Lean → `exists_thetaData_fitsCurve`, `ThetaData.FitsCurve.exists_addEquiv_point`.

- Previous review: no findings to repair; its C01, C02 and N01 quote passages that are unchanged at this head (README lines 29 and 100; the supplier's consumer list; README line 21) and are repeated above.
- Source locators: OAI26BSD, the 11 locators of "Relation to the manuscript" read at the text with printed pages 24–37 (OAI26BSD lines 1111, 1130, 1142–1146, 1154–1180, 1213–1216, 1457–1463, 1495–1538, 1700–1733, 1765, 1793–1795), all correct. OAI26lib at commit 25d68c0: 21 files fetched; every declaration name of the 14 Locators lines is in its file; Atlas and Theta read whole, Phase, Factor, Model, Coord, Existence, HW and Place read at the statements, against 1.3, 2.5, 2.7, 3.8, 3.10 and 4.11–4.14.
- Library: 43 Tau Ceti declarations located at the pin by name and file; the statements of `thetaSections`, `weilPairing` with `algebraMap_weilPairing`, `translation`, `UpperHalfPlane.periodPair`, `jacobiThetaOne_add_lattice`, `weierstrassZeta_add`, `exists_g₂_g₃_eq`, `exists_ringEquiv_extend`, `mem_range_algebraMap_iff_fixed` and `frobeniusTrace_quadraticTwistOf_zero_neg_div_four` read with their hypotheses.
- Cross-roadmap citations: 17 on needs lines (table above) and 6 in prose (SpecialFunctionsTheta §1.5, EllipticFunctionsLiouvilleTheory §3.2, ModularCurvesPartII §1.4a, SpecialFunctionsLame §5.1, HeightsRationalPointsAndObstructions §§0.19, 0.23, 0.24, RankAndOrderOfVanishing §5.3 at its open head) resolved. RankAndOrderOfVanishing does not cite this roadmap, so there is no cycle. The named consumers exist as board packages.
- Automatic checks: all passed. Dependency check: `depcheck: 157 roadmaps, 819 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 19d1e784e0d3`.
- Elaboration: `Suggested.lean` gives 8 warnings, all `sorry`; the elaborated types of its declarations were compared with the README and no binder is lost (β, T and every hypothesis explicit). One-tactic probe on a copy of the file (`rfl`, `simp`, `infer_instance`, `trivial`): none of the 8 theorems closes.
- Clauses the collection does not carry: 1.3(d), 2.7(d) and 4.12(a) (three of the eight Lean theorems) are marked "argued here"; they compare the collection's notions with Tau Ceti's Weil pairing and theta functions and with Mathlib's point group, from cited sections and pinned declarations, and were recomputed above.
- Filed text: 20 sections compared (scope, statuses, owned elsewhere, notation, §§1–15, why it matters, known sources; board issue 41709); departures: none. The earlier corrections for the items filed under GlobalAndLocalRegisters (owned elsewhere, §§11–13) hold; the filed addition to §4.3 is carried as the new §4.5; the auxiliary torsion point and the extensions "chosen once" are stated for every choice, which contains the filed statements.
- Supplier addition: §4.5 is at the end of Layer 4 with the next free id, in the supplier's form, with a needs line and no record line; its statement follows from §§2.1, 3.1, 4.3 by the route written; Tau Ceti has only `weierstrassZeta_add` (needs ℘(u) ≠ ℘(v)), so nothing is duplicated; its Lean declaration is appended after the namespace and warns only of `sorry`.

Overlap check: read EllipticFunctionsLiouvilleTheory, SpecialFunctionsJacobiElliptic, ImaginaryQuadraticClassNumber, RankAndOrderOfVanishing, SpecialFunctionsLame and ThetaFunctionsAndUnitsOfCMLattices. Shared objects: the ζ-slope chord law (owner EllipticFunctionsLiouvilleTheory, §4.5 added here and cited); the oddness of ζ (Tau Ceti `PeriodPair.weierstrassZeta_neg`; SpecialFunctionsLame §5.1 named only); the arithmetic joint statement (owner RankAndOrderOfVanishing §5.3, named as a consumer). No other roadmap, on main or open, states Hamel projections, theta data in this sense or theta models. Nothing else shared.

Source independence: 18 passages compared with 2 sources (OAI26BSD at its 11 locators; OAI26lib's docstrings and structures in Phase, Theta, Factor, Model and Atlas against 1.3, 2.5, 2.7, 3.10, 4.11–4.14 and the Lean docstrings), none shared beyond a five-word technical phrase ("of small relative rank and", OAI26BSD line 1135). Largest share: OAI26lib, the Locators lines of all 14 sections. Contents compared with OAI26lib's EC file list: the order is its import order, which the needs lines force (1.3 on 1.1–1.2, 2.5 on 2.4, 2.6 on 2.5, 2.7 on 2.6, 3.8 on 2.7, 3.10 on 3.8–3.9, 4.11–4.14 in a chain); files are merged (Section with Sigma, Division with Factor) or split (Atlas over 4.11–4.14): independent.

Research link: the existence statement 4.14(d) is the hypothesis `EC.Existence` of `arithmetic_of_window` in OpenAI's formal library (OAI26lib, 2026, RankCircuits/Analytic/HW.lean, read), behind the rank statement of OpenAI's BSD manuscript (OAI26BSD, 2026); Layers 1–3 are its presentation of E(ℂ) on (ℝ/ℤ)². Rests on the sources read and on the README.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”) meets the tests of published mathematics, personal mathematics and fit: theta data, theta models, bases, environments and the existence statement are carried by OAI26lib (openai/math, RankCircuits/EC), part of the BSD work built on its arithmetic tensor geometry (OAI26BSD references [66], [67]). Field: number theory. The sources' author is OpenAI; none of them is the pull request's author.

## Not verifiable

- Whether OAI26lib's `existence` (EC/Existence.lean) and `arithmetic_of_window` compile without `sorry` in their import closures: the files were read as text (no `sorry` or `axiom` in those two files) and nothing was built.
- The sections of SpecialFunctionsTheta §§1.1 and 4.1 were checked at their headings and opening statements only; the two facts of them that 2.4(a) uses (the series and the triple product) are also pinned Tau Ceti declarations.

## Source issues

- none

## For the human reviewers

- Licence: `ThetaModel`, `MetrizedThetaModel` and `ThetaBase` in `Suggested.lean` reproduce, with renamed fields, the fields and their order of `Model`, `Geo` and `Base` in OAI26lib EC/Atlas.lean (Apache-2.0 per the filing). Whether a notice is owed is yours to decide.
