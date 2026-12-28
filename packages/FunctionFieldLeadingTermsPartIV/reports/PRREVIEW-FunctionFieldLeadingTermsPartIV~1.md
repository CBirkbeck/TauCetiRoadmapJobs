# Review of FunctionFieldLeadingTermsPartIV (pull request #9893 at 17cf8a3)
**Verdict:** accepted

**Summary.** Accepted: every statement I instantiated holds (the incomplete Euler product, continuation and leading term in `q^(1−s)`, positivity after removing a positive factor, the two main terms, the sign over the torus, the deductions and the comparison), the six Lean headlines elaborate and say what the README says, the supplier additions DeligneWeightsAndPurity §4.8 and SchemeAndStackFoundations §2.27 state what 3.8 and 5.12 use, and every sampled locator was found where it is cited. Three small corrections and one format note, none blocking: the new SchemeAndStackFoundations §2.27 shares its id with an addition of RankGapsOnThickCrosses, which must merge first; two sentences call the sign class of FunctionFieldLeadingTerms §1.5 (b) proved without its hypothesis (R₀); and a Check in 2.3 overstates for a general constant. One licence question, about six Lean definitions that follow the formal library, is left for the human reviewers.

## C01 — The new SchemeAndStackFoundations §2.27 takes an id that RankGapsOnThickCrosses, on which 5.12 depends, also adds

The same id §2.27 in SchemeAndStackFoundations is added by four open pull requests: this one (*Naturality of the Godement comparison…*), #7685 (RankGapsOnThickCrosses: *Étale direct images along integral morphisms*, followed by its §2.28 *Godement cochains on the small étale site*), #8268 and #8864. 5.12 (c) and the new §2.27 both rest on #7685's §2.28, and the merge order puts RankGapsOnThickCrosses first, so this pull request will merge second. The second to merge renumbers its addition and its citations of it. Here those are the Conventions (line 138), 5.12 (c) (line 1109) and (h) (line 1171), the *Needs:* line of 5.12 (line 1206), the Layer 5 Dependencies (line 1355), Scope and ownership (lines 1404 and 1440) and the supplier contract (line 1575). When you renumber, the étale section could also be cited by its id (§2.28 at that head) instead of as "SchemeAndStackFoundations Layer 2, its section on Godement cochains on the small étale site". The scheduler would then see one section rather than the whole of Layer 2.

## C02 — Two sentences call the class of the sign proved, while 3.9 proves it only given (R₀) over `𝔽_p`

The first is in Downstream consumers (line 1368): "FunctionFieldLeadingTerms (the class of the sign of its §1.5 (b), proved in 3.9)". The second is in the pull request's description: "It also proves the sign class of FunctionFieldLeadingTerms". 3.9 (b) proves the class given five classes, and 3.9 (c) given (R₀)_(𝔽_p) for every prime `p`. ResolutionInPositiveCharacteristic §8.1 defines (R₀)_k, and its Conventions say that a statement taken as a hypothesis "is never asserted", so no section of the tree proves the class outright. FunctionFieldLeadingTerms states §1.5 (b) with no hypothesis, so a reader of these two sentences takes it as proved unconditionally. The fix is to write "proved in 3.9 given (R₀)_(𝔽_p) for every prime `p` (3.9 (c))" in the README, and "given the resolution statement (R₀) over every `𝔽_p`" in the description.

## C03 — The first Check of 2.3 says that a bound `C·p^d` fails for `n ≥ 2`, which holds for the `C = 1` just found but not for every `C`

The sentence is at line 436: "a bound `C·p^d` independent of `k` fails for `n ≥ 2`". Take `Y = 𝔸¹` and `C = p`: `C·p = p²` still bounds `#Y(𝔽_(p²)) = p²`. A bound in `p` alone fails only once `p^(n−1) > C`. It would read: "fails for every `C` once `p^(n−1) > C` (for `C = 1`, from `n = 2`)".

## N01 — 3.9 quantifies over leads but does not cite FunctionFieldLeadingTerms §1.3

3.9 (b) and `sign_on_torus` quantify over leads (FunctionFieldLeadingTerms §1.3 (a)). Its *Needs:* line and the Layer 3 Dependencies list only that roadmap's §§1.5 and 1.26. The edge already holds through §2.4, so nothing is scheduled wrongly; adding "§1.3 (clause (a))" would make the line complete.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions, Frobenius witness | `ℙ¹_k`; `𝔾_m/𝔽₂`, `ℓ = 3` | `ℙ¹`: `1 + 1/q = #ℙ¹(k)/q`, geometric gives `1 + q`. `𝔾_m`: Kummer class fixed, `f^* = 1/2` on `H¹`, `abs² = 1/4 ≠ 2^(−1)` | holds | none |
| 1.1 (a)–(j), Checks | `A = 0`; constant `E/ℙ¹`, `p = 2`, `a = 1` | `A = 0`: formula `1`, `L ≡ 1`. `E`: `den(1) = N₀·N₀/p`, `L(1) = p/N₀² = 1/2` = formula `1·2/4` | agree | none |
| 1.1 (c), (f) | `L = s − 1`; `h = 2` on `ℤx × ℤy`, `deg B = 2` | `Leading(L, 1, 1)` and no `(0, a)`; `Regulator(h, 2 log p)`, `log q` would give `4 log p` | holds | none |
| 1.2, one-primary class | `A = 0`; OAI class `KatoTrihan` | all primary parts of `Ш = 0` finite; OAI body: `∃ ℓ` prime with `primaryComponent` finite gives `Claim` | matches source | none |
| 2.3 (c), (d), `incomplete_euler_product` | `E × 𝕋_p`; `y² + y = x³` over `𝔽₂` at `T² + T + 1`, `z = 1/2` | trace sum `(p^n − 1)(α^n + β^n)/p^n` = `gh_n` of torus fraction; factor `(1 + z²/2)^(−2) = 64/81`, without multiplicity `8/9` | holds | none |
| 2.3 (a), first Check | `𝔸¹/𝔽_p`; `𝔾_m ⊂ 𝔸¹` | `#𝔸¹(𝔽_(p^n)) = p^n`; `C·p` with `C = p` still bounds `n = 2`; `4 − 3 = 1 ≤ 4⁰` | Check overstated | C03 |
| 2.4 (a)–(e), `lead_pos_of_bounded_ghost_add` | `(1, 1 − X)`; `(1 − 2X, 1)`; `(1 + X, 1)`; `G = (1, 1 − 2X)` | `gh_n`: `1`; `−2^n`, `F(0.9) = −0.8`; `(−1)^(n−1)`, lead `(0, 2)`; sum `0` with `G(1) = −1`, `a = −1` | `G(1) > 0` needed; holds | none |
| 2.5 (a)–(d), `continuation_of_germ` | `e = 2`, `F = (1, 1 − X²)`; `V` empty | uncontracted read in `z²`: `1/(1 − z⁴) ≠ F(z)`; contracted `(1, 1 − X)`: `1/(1 − z²)`; empty `V`: `num = den`, `lValue = 1` | holds | none |
| `leading_of_germ` | `F = (1 − X², 1)`, `e = 2` | lead `(1, 2)`; `L′ = 1 − p^(2(1−s))`, `L′/(s − 1) → 2 log p = a·(log p)¹` | holds | none |
| 3.6 (a)–(c) | `{1/2, 1/2}`; `E/𝔽_q`; `E × 𝕋_p`; `d = 0` | `1/4 ≤ 9/4`; `1/q ≤ 9/q`; `(p^n − 1)/p^n ≤ 9`; `0 ≤ 1/#k` | holds | none |
| 3.7 | `E/𝔽_p`; `ℙ¹` | eigenvalues `1/α`, `1/β`: `−p^n(α^(−n) + β^(−n)) = −(α^n + β^n) = gh_n(1 − aX + pX², 1)`; `ℙ¹`: `L = (1, 1)`, `L(1) = 1` | holds | none |
| 3.8 (a)–(d), `two_main_terms` | `ℙ¹ × ℙ¹`; a curve; semi on `Spec Ω` | `(q + 1)²/q − q = 2 + 1/q ≤ 3 = dim H² + dim H⁴`; curve: difference `1`; one fixed point, trace `1` | holds | none |
| 3.9 (a)–(c), `sign_on_torus` | `E × 𝕋_p ⊂ E × ℙ¹`; `y² + y = x³` over `𝔽₂`; `A = 𝕋_p` | `gh_n(L) + gh_n(F) = −a_n/p^n`, at most `2`; `L(1) = (3/2)/3 = 1/2 = 1/p`; zero: lead `(0, 1)` | positive; given (R₀) | C02, N01 |
| 4.16 | zero family; `E × 𝕋_p` | `lead(f, 1) = 1`; `volume = p·(N₀/p)² = N₀²/p`, `lead(f, 1) = 1/p` = lead of the torus fraction | holds | none |
| 4.17 | zero triple; `Φ` = "is the data of a family with `KT`" | zero family over every window has `KT`; with that `Φ` the class says every dual tuple arises so (OAI `SpreadKT`) | matches source | none |
| 4.10 (c), (e), (f) | `E × 𝕋_p`, ends `0`, `∞`; `h = 2`, `M = ℤ ⊕ ℤ/2` | `u = (N₀/p)²`, `a/u = (1/p)·p²/N₀² = p/N₀²` = formula; `r = 2 log p`, torsion generator added: unchanged | holds | none |
| 4.11 | `A = 0` | minimal finiteness with any `ℓ ≠ p`; `Claim(0)` with formula `1` | holds | none |
| 5.12 (c)–(f) | `O(1)` on `ℙ¹/𝔽₄`; `L′ = 1 − p^(1−s)`; `H⁰_God` on `Spec 𝔽_p` | absolute degree `2`, degree `2 log 2 = log 4`; `Leading(L′, 1, log p)`, order `1`; `Γ(G(ℤ))` a product, `H⁰ = ℤ` | holds | none |
| 5.13 | OAI `birch_swinnerton_dyer` | `StatementComparison.birch` applied to the closed terms of LocalSetup, ProperHeights, TheoremA: the givens of 5.12 | matches | none |
| 5.14 | assembly file at 25d68c0 | `GmSign.functionBSD` l.412 (Resolution.Available l.419), `KatoTrihan` l.475, `MinSha` l.501, `TheoremA` l.516 | statuses hold | none |
| 5.15 | `E/ℙ¹`; nonsplit `I₅` | `L(1) = p/N₀²`; Frobenius `−1` on `ℤ/5` fixes `{0}`, `c_v = 1`; orbits `{0}, {1, 4}, {2, 3}`: `3` | holds | none |
| DeligneWeightsAndPurity §4.8 (addition) | `ℙ¹`; `Spec 𝔽₄` over `𝔽₂`; `ℙ¹ ⊔ ℙ¹` | `1 + 1/q`; `g^*` swaps the two points, trace `0 = #X₀(𝔽₂)`; `2 + 2/q = #X₀(k)/q` | holds | none |
| SchemeAndStackFoundations §2.27 (addition) | degree `0`; one-point space, `ℤ →(2) ℤ → ℤ/2` | `H⁰` = equaliser = `Γ(X, F)`; `G = id`, injection `×2` has no retraction (`2m = 1`), extension `m ↦ m/2` into `ℚ` | holds; id collides | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1 and 1.2 | #8864 head | yes | bases, degrees; `A_K`, `Ш(A/K)`, (e) comparison |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §§4.2 and 10.4 | #8015 head | yes | `Ш = Br(E₀ × ℙ¹) = 0`; continuation and regulator clauses identical |
| 1.1 | AbelianDualityAndLifting §1.1 (a1), (a2), (b) | #9810 head | yes | (a2) coverage with `ofGeometricallyIntegral` |
| 1.1 | NeronModelsAndHeights §§2.2 and 3.4 | #9780 head | yes | `c_v` Galois-fixed components; `volume = q^χ·∏ vol_v` |
| 1.1 | NeronModelsAndHeightsPartII §§2.2 and 3.3 | #9835 head | yes | local polynomial (b); height, witness, regulator |
| 1.1 | JacobianChallenge §E.2 | main | yes | projectivity |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2; DivisorClassesOnSurfacesOverFiniteFields §4.2 | heads | yes | étale = fppf `H¹` for smooth `A` |
| 2.3 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | #8864 | yes | `K` infinite, `deg B ∣ deg v` |
| 2.3 | NeronModelsAndHeightsPartII §§1.1 and 1.6 | #9835 | yes | fitted polynomial, (b)(i),(v), (d) extension of field; theorem for every good group |
| 2.3 | FunctionFieldLeadingTerms §§1.1 and 1.26 | #9842 head | yes | ghost components; `IsL` by `finsum` over morphisms |
| 2.3 | AbelianDualityAndLifting §1.1 | #9810 | yes | (a3) abelian schemes |
| 2.3 | WeilConjectures §0.2; DeligneWeightsAndPurity §1.5 | main | yes | orbit count; `N_m = ∏(1 − a_i^m)` |
| 2.3 | SieveMethodsAndPrimePatterns §5.4 | main | yes | its *Uniform algebraic point counts* |
| 2.4 | FunctionFieldLeadingTerms §§1.1 and 1.3 | #9842 | yes | (b) additivity, ring maps; (a) leads, products |
| 2.5 | DivisorClassesOnSurfacesOverFiniteFields §10.4; DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | heads | yes | continuations; degrees |
| 2.5 | FunctionFieldLeadingTerms §§1.1 and 1.3 | #9842 | yes | — |
| 3.6 | NeronModelsAndHeightsPartII §§1.1 and 1.6; NeronModelsAndHeights §1.1; AbelianDualityAndLifting §1.1 | heads | yes | `P_G(1) = #G(k)/q^d`; torus, window of the line |
| 3.7 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8 | #8589 head | yes | (b) `exists_picVar`, injective, `n·`torsion in image |
| 3.7 | NeronModelsAndHeightsPartII §§1.1 and 1.6 | #9835 | yes | (d) arithmetic polynomial = charpoly of `σ_*` |
| 3.7 | FunctionFieldLeadingTerms §§1.1 and 1.2 | #9842 | yes | `gh_n(det(1 − XA)) = −tr(A^n)` |
| 3.7 | SchemeAndStackFoundations §§2.1 and 2.11; EtaleCohomologyFoundations §§F.3 and F.4.5 | main | yes | pullback, Kummer; finiteness, rational realisation |
| 3.8 | DeligneWeightsAndPurity §§4.3 and 4.8 | main; this PR | yes | weight `i`; arith (the addition) |
| 3.8 | EtaleCohomologyFoundations §§F.3.0, F.3, F.4.2, F.4.5 and F.10.2 | main | yes | `H^q = 0`, `q > 2 dim X`; `q`-power pullback is geometric |
| 3.8 | GL2AutomorphicRepresentationsAndTransfer §§R17.6.3a and R17.6.3b | main | yes | Lefschetz–Verdier; contracting, isolated point: stalk trace |
| 3.8 | NeronModelsAndHeightsPartII §1.6; DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8; FunctionFieldLeadingTerms §1.1 | heads | yes | — |
| 3.9 | ResolutionInPositiveCharacteristic §§8.1 and 9.4 | main | yes | (R₀)_k, Lean body identical; 9.4 (c) given (R₀)_k |
| 3.9 | FunctionFieldLeadingTerms §§1.5 and 1.26 | #9842 | yes | (b) class of the sign (§1.3 not listed: N01) |
| 3.9 | NeronModelsAndHeightsPartII §1.1; NeronModelsAndHeights §1.1; AbelianDualityAndLifting §1.1 | heads | yes | — |
| 4.16 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1 and 1.2; NeronModelsAndHeights §§2.2 and 3.4 | heads | yes | windows, `Ш`; volumes |
| 4.16 | NeronModelsAndHeightsPartII §§3.3 and 3.4; FunctionFieldLeadingTerms §§1.3, 1.26 and 1.27 | heads | yes | height, regulator; families (a), generic triple (b) |
| 4.17 | FunctionFieldLeadingTerms §1.27; NeronModelsAndHeights §§1.1 and 2.2; AbelianDualityAndLifting §1.1 (b); DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | heads | yes | — |
| 4.10 | NeronModelsAndHeightsPartII §§1.1, 1.6, 2.2, 3.3 and 3.4 | #9835 | yes | §2.2 (c) and §3.4 (b) are "Prove" targets |
| 4.10 | NeronModelsAndHeights §§2.2 and 3.4; AbelianDualityAndLifting §2.4 | heads | yes | (b)(1) existence; (existence) of the dual |
| 4.10 | FunctionFieldLeadingTerms §§1.3, 1.26 and 1.27; DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | heads | yes | — |
| 4.10 | SchemeAndStackFoundations §§2.5 and 2.6 | main | yes | Noetherian vanishing; finiteness for proper over Noetherian base |
| 4.11 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.3; AbelianDualityAndLifting §1.1 (a2) | heads | yes | minimal finiteness; coverage |
| 5.12 | DivisorClassesOnSurfacesOverFiniteFields §§10.1, 10.2, 10.4, 10.7 and 10.8 | #8015 | yes | packages; `NT`, Setup, local polynomials; (1)–(9); headline |
| 5.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1 and 1.2; DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | heads | yes | 1.2 (e); `Dual` in (d) |
| 5.12 | NeronModelsAndHeightsPartII §§2.2, 3.3, 3.4 and 3.5; NeronModelsAndHeights §2.2 | heads | yes | (g) local setup and §3.5 are "Prove" targets; (d) comparison |
| 5.12 | AbelianDualityAndLifting §1.1 (a1), (a2), (b), (g) | #9810 | yes | (g) tangent modules |
| 5.12 | SchemeAndStackFoundations §2.27 | this PR | yes | Zariski naturality and `δ`, pullback on both sites; id collides (C01) |
| 5.12 | SchemeAndStackFoundations Layer 2 (Godement cochains on the small étale site) | #7685 head, §2.28 | yes | `etaleGodement_cohomology` isomorphism of `δ`-functors |
| 5.13 | DivisorClassesOnSurfacesOverFiniteFields §10.8 | #8015 | yes | — |
| 5.15 | DivisorClassesOnSurfacesOverFiniteFields §§4.5, 5.3 and 10.7 | #8015 | yes | BSD(A); KT03; (c) proved without (R) |
| 5.15 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.3 and 5.2; DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8 | heads | yes | 5.2 (c) given Strong(p), JR(K); 3.8 (a) JR(K) |
| 5.15 | NeronModelsAndHeightsPartII §§2.2, 3.4 and 3.5; NeronModelsAndHeights §2.2 | heads | yes | — |

Downstream use: the one-primary class (1.2; what DivisorClassesOnSurfacesOverFiniteFields §10.7 (a) transcribes), 6 clauses: base → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; abelian variety → AbelianDualityAndLifting §1.1 (a1); `Ш(A)[ℓ^∞]` finite → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 with Mathlib `AddCommGroup.primaryComponent`; `Claim(A)` fields → 1.1 (d)–(j) over NeronModelsAndHeights §§2.2, 3.4 and NeronModelsAndHeightsPartII §§2.2, 3.3; continuation and leading term → 2.5 (b), (c), 4.10 (e), (f); conclusion → 4.10 (given the transfer class 4.17 (b)) and 5.15 (DivisorClassesOnSurfacesOverFiniteFields §10.7 (c)).
Downstream use: the class of the sign (FunctionFieldLeadingTerms §1.5 (b)), 5 clauses: prime `p` and `𝕋_p` → NeronModelsAndHeights §1.1; abelian scheme → AbelianDualityAndLifting §1.1 (a3), Tau Ceti `TauCeti.AlgebraicGeometry.AbelianScheme` with `IsHProjective`; `IsL` → FunctionFieldLeadingTerms §1.26 (Lean: fitted polynomials, NeronModelsAndHeightsPartII §1.1 (a)); lead → FunctionFieldLeadingTerms §1.3 (a); `a > 0` → 2.3 (a), 2.4 (e), 3.6 (b), 3.8 (c), ResolutionInPositiveCharacteristic §§8.1 and 9.4 (c), stated in `sign_on_torus`.
Downstream use: the comparison 5.12 (DivisorClassesOnSurfacesOverFiniteFields §10.8), 9 clauses (1)–(9): Ш → 5.12 (c) with DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 (e), SchemeAndStackFoundations §§2.27, 2.28 (#7685); points, heights → (d) with NeronModelsAndHeightsPartII §§3.4 (b), 3.5; duals → (e) with DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 (d); Néron models → (g); local polynomials, continuation, meromorphic order → (f) with NeronModelsAndHeightsPartII §2.2 (g), Mathlib `meromorphicOrderAt`; volume data → (h) with Tau Ceti `rightDerivedΓIsoGodement`, `moduleCohomologyForgetComparison`; packages → (i) with DivisorClassesOnSurfacesOverFiniteFields §10.2.

- Source locators checked against the text: 31 (OAI26lib 20 files at 25d68c0, about 120 declaration names, all present with the stated content; OAI26TCD Theorem 1.2 and §1 p. 2, §13.2 p. 63, §13.4 p. 70, §13.5 pp. 73–74; MilneADT III Proposition 9.6 and Corollary 9.7, hypotheses p. 297, statements p. 298).
- Library declarations opened at the pins: Mathlib 24 (among them `HasSum.cexp` in Analysis/SpecialFunctions/Exp.lean, `Polynomial.contract` in Algebra/Polynomial/Expand.lean, `AlgebraicGeometry.Scheme.EllAdicCohomology`, an additive group only); Tau Ceti 13 (AbelianScheme/Basic.lean, Morphisms/Projective.lean, Cohomology/Basic.lean, Godement/Basic.lean, Cohomology/Forget.lean, SheafCohomology/Pullback.lean, Neron/Model.lean, AbelianVariety/Basic.lean, TateModule.lean).
- Cross-roadmap citations resolved: 46 rows above (16 roadmaps; 7 read at their open heads); `ResolutionByProjectiveModifications` and `IsHProjective` bodies identical to ResolutionInPositiveCharacteristic's `Suggested.lean`.
- Automatic checks: every check passed at this head. My reruns: `depcheck: 167 roadmaps, 1147 edges, 0 problem(s)`; `sections: 0 finding(s) against 10d011f5fe4c`.
- Elaboration of `Suggested.lean` with `lake env lean`: six "declaration uses `sorry`" warnings, nothing else. I compared all 20 elaborated signatures with the README and found no lost binder. One-tactic probe decided by reading: none of the six theorems closes in one tactic.
- Filed text: 14 sections compared (board issue 45413); departures: none. The filed TransferToTheTorus §1 (b), (c) are followed to FunctionFieldLeadingTerms §§1.26 and 1.27, and §1 (a), (d)–(f) are stated in 4.16 and 4.17, since that board target has no text.
- Overlap check: read NeronModelsAndHeightsPartII, FunctionFieldLeadingTerms, FunctionFieldLeadingTermsPartII, NeronModelsAndHeights, DivisorClassesOnSurfacesOverFiniteFieldsPartIII (open), and TwistedBundlesAndHermitianPencils and ResolutionInPositiveCharacteristic (main). Owners: fractions, ghosts, leads, `IsL`, families → FunctionFieldLeadingTerms (cited); Frobenius and local polynomials, heights → NeronModelsAndHeightsPartII (cited); Néron models, volumes, torus → NeronModelsAndHeights (cited); bases, `Ш` → DivisorClassesOnSurfacesOverFiniteFieldsPartIII (cited); (R₀) → ResolutionInPositiveCharacteristic §8.1 (cited); `KT(f)`, the torus and transfer classes → this roadmap (FunctionFieldLeadingTerms names TransferToTheTorus, a board target with no text). FunctionFieldLeadingTermsPartII and TwistedBundlesAndHermitianPencils share nothing. FunctionFieldLeadingTerms §4.23 is a formal `ℓ`-adic series, not 2.3's complex convergence.
- Ownership against open pull requests: checked with the open checkouts and `roadmaps grep`; no `Suggested.lean` name clashes with another roadmap's fully qualified name.

Source independence: 36 passages compared with 3 sources, none shared beyond formulas and standard terms; largest share OAI26lib, 24 of 33 citation blocks; contents compared with the OAI26lib FunctionFieldBSD module tree: sections correspond to its files, but the layer order is forced by the *Needs:* lines (Layer 3 needs 2.3 and 2.4, 4.10 needs 2.3–2.5, 5.12 needs 4.10) and the layers are named by their mathematics: independent.
Research link: 1.2, 4.10 and 5.15 are the theorem of Kato and Trihan (2003) that one finite primary part of `Ш` gives BSD over global function fields (for Jacobians, Milne, ADT III Proposition 9.6 and Corollary 9.7); OAI26TCD (2026, Theorem 1.2) proves BSD outright; this rests on the README's sources and the texts I read.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the tests of published and personal mathematics and of importance for the OAI26lib-carried targets (FunctionFieldBSD: Euler-product germ, sign, two main terms, internal statement, comparison); the one-primary class is Kato–Trihan, Invent. Math. 153 (2003); the field is number theory; no author of a source matches CBirkbeck.

## Not verifiable

- KT03, the main theorem of Chapter I, p. 541 (cited in 1.2 and, through DivisorClassesOnSurfacesOverFiniteFields §5.3, in 5.15): paywalled, recorded in the manifest as uncertified; not read.
- The venue of KT03 (Invent. Math. 153 (2003), 537–592) is taken from the README and from reference [39] of OAI26TCD; the publisher's page was not opened.

## Source issues

- **Misprint** in MilneADT at III, proof of Corollary 9.7, p. 298: the source says that the equivalence follows from part (b) of "the theorem"; it should say part (b) of Proposition 9.6; affects nothing.

## For the human reviewers

- Licence: `Suggested.lean`'s `Leading`, `Continuation`, `lValue`, `Germ`, `IsLead` and `ghost` follow, in name and body, OAI26lib declarations (openai/math 25d68c0: FunctionFieldBSD/BirchSwinnertonDyer.lean, LFunctions/Continue.lean, LFunctions/Defs.lean); the filed licence field says Apache-2.0.
