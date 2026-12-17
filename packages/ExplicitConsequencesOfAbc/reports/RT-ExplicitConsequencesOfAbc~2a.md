<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37605#issuecomment-7823783876 -->
Red team round 2 pass a (claude) of 9d74585

Verdict: accepted

**Source independence:** 9 passages compared with 1 source (9 of its files opened this round at commit 91ea0fd), none shared (the source is Lean code without prose); largest share AAC26, 34 of 34 locators; contents compared with AAC26's folder layout (P5: AbcPolynomialMethod, DiophantineApplications, ExplicitAbcCorollaries, SzpiroConjecture; P10: six folders under SzpiroConjecture): independent, the order 1→2→3, 4→5→6→7, 8→9→10 being forced by the *Needs:* lines (2.3 needs 1.1–1.3; 5.2 needs 4.4 and 4.6; 6.1 needs 5.1–5.3; 7.2 needs 5.1 and 7.1; 9.2 needs 8.1; 10.1 needs 7.1, 8.3 and 9.2).

**Research link:** The headlines are explicit forms of "abc implies modified Szpiro" (Oesterlé 1988 and Szpiro 1990, as the pinned Tau Ceti file `TauCeti/AlgebraicGeometry/EllipticCurve/Szpiro.lean` cites them) and of the conductor bounds at 2 and 3 (Serre 1987; Brumer–Kramer 1994, as NeronModelsAndSemistableAbelianVarieties §5.3g cites them); Layer 3 is Langevin's theorem with constants (TruncatedCountingAndTheAbcConjecture §2.3). Rests on the README and those roadmaps.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"): AAC26, the unrefereed Alpöge–Anonymous–Claude Lean repository (read at its commit 91ea0fd), carries all four headlines, which meets the tests of published mathematics, personal mathematics and importance. Field: number theory. No cited author is the pull request's author. Fit: the pinned Tau Ceti has every carrier but the Faltings height.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Every finding and small correction of round 1 is repaired at this head, and no repair introduced an error: the new outline of 3.3, the new route of 4.3, the new route of 9.1 at p = 2, 3 and the changed proof of the supplier addition were each recomputed and checked against the source, the pins and the supplier sections. The full pass was run again on all 34 sections and all 13 declarations. Accepted; two small corrections and two format notes, none blocking.

Source independence: 9 passages compared with 1 source (9 of its files opened this round at commit 91ea0fd), none shared (the source is Lean code without prose); largest share AAC26, 34 of 34 locators; contents compared with AAC26's folder layout (P5: AbcPolynomialMethod, DiophantineApplications, ExplicitAbcCorollaries, SzpiroConjecture; P10: six folders under SzpiroConjecture): independent, the order 1→2→3, 4→5→6→7, 8→9→10 being forced by the *Needs:* lines (2.3 needs 1.1–1.3; 5.2 needs 4.4 and 4.6; 6.1 needs 5.1–5.3; 7.2 needs 5.1 and 7.1; 9.2 needs 8.1; 10.1 needs 7.1, 8.3 and 9.2).

Research link: The headlines are explicit forms of "abc implies modified Szpiro" (Oesterlé 1988 and Szpiro 1990, as the pinned Tau Ceti file `TauCeti/AlgebraicGeometry/EllipticCurve/Szpiro.lean` cites them) and of the conductor bounds at 2 and 3 (Serre 1987; Brumer–Kramer 1994, as NeronModelsAndSemistableAbelianVarieties §5.3g cites them); Layer 3 is Langevin's theorem with constants (TruncatedCountingAndTheAbcConjecture §2.3). Rests on the README and those roadmaps.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"): AAC26, the unrefereed Alpöge–Anonymous–Claude Lean repository (read at its commit 91ea0fd), carries all four headlines, which meets the tests of published mathematics, personal mathematics and importance. Field: number theory. No cited author is the pull request's author. Fit: the pinned Tau Ceti has every carrier but the Faltings height.

## Round 1 findings, verified at this head

| round-1 remark | state | witness at 9d74585 |
| --- | --- | --- |
| a/F01 (P2), 3.3 had no route | repaired | 3.3 now has "The induction statement", "All roots rational", "Descent" and "Transfer to G and to g", and 3.2 says what each of q₁–q₁₅ bounds. Recomputed: A/C = 1 + O(X^(1−m)) gives deg E ≤ deg A + 1 − m; dividing a·h ≤ (1 + η)(N_g + (a + 1 − m)h + B + c) + q₃ by 1 + η, η = ε/(a + 1), gives (m − 1 − ε)h ≤ N_g + B + c + q₃; G = g⁺∘p/p′ is squarefree with the roots of g⁺∘p, so g ∣ G; 1/(e(n + 1) + 1) ≤ ε/deg p. The source's induction (AAC26 P5/PVR/DescendedBlowupData.lean, lines 43–100 of the worker's text) has the same four steps, the bound −log 2 ≤ B and the same use of the third coordinate. The Belyi declaration that pass a proposed is rightly not cited: the step is one descent per non-rational root. |
| a/C01, b/C02, binary forms | repaired | "Its qualitative form over ℚ … is defined in TruncatedCountingAndTheAbcConjecture §2.1, and §2.3 there (Langevin's theorem) proves that abc is equivalent to it". Both sections read at that roadmap's open head; for x = s/t in lowest terms, N_f(x) = log rad(t·t^e·f(s/t)) and r − 2 = e − 1. |
| a/C02, TameSzpiro §§2.2, 3.1 | repaired | New "Not here" bullet. Read at TameSzpiro's open head: §3.1 gives H ≤ 6^(27+ε)·K^(6/(1−5η))·U·P^(1+ε/6), so I₀* (g = 6, t = 0) contributes 6; here p² contributes 2·6(1 + ε)/(1 − 5ε). |
| a/C03, 9.1 at p = 2, 3 | repaired | "Ogg's formula (NeronModelsAndSemistableAbelianVarieties §5.3e), with the number of components … equal to the component count of the symbol … (§5.3b), gives ord_p Δ = f(E) + componentCount(s) − 1. The bounds f(E) ≤ 2 + 6 = 8 over ℚ₂ and f(E) ≤ 2 + 3 = 5 over ℚ₃ (§5.3g)". All three sections read on main; §5.3b's counts (1, n, 1, 2, 3, 5, n + 5, 7, 8, 9) are those of Tau Ceti `TauCeti.ReductionSymbol.componentCount` (max 1 n, 1, 2, 3, n + 5, 7, 8, 9); 8 + m − 1 = m + 1 + 6 and 5 + m − 1 = m + 1 + 3. p ∣ c₄ now cites `WeierstrassCurve.IsTateTerminal.dvd_c₄`, which has exactly the hypothesis "s is no I_n". |
| a/C04, 7.1 bridge | repaired | *Needs:* of 7.1 lists "§§1.1, 1.7" and `WeierstrassCurve.periodLattice_eq_iff_g₂_eq_and_g₃_eq`, which at the pin reads `E.periodLattice = L.lattice ↔ L.g₂ = E.c₄ / 12 ∧ L.g₃ = E.c₆ / 216`. |
| a/C05, b/C01, "exactly twice" | repaired | The addition cites `PeriodPair.weierstrassP_eq_weierstrassP_iff` and `ZLattice.covolume_eq_measure_fundamentalDomain` in its proof and its *Needs:*; both exist at the pins. |
| a/C06, n = 0 | repaired | "For a = 1 and b = 3^(2^n) − 1 with n ≥ 1". |
| a/N01, b/N01, contract lists | repaired | The Conductor line has `pow_dvd_absNorm_algorithmicConductor_iff`; the four unused names are gone; all 93 library names in the README and the addition resolve at the pins. |
| b/C03, 2.2(d) | repaired | "A sanity check that Q is the library's notion with the constant fixed … asks for no proof of its own." |
| b/C04, 4.3 | repaired | The route is the direct one (u = ϖ^t/6, discriminant valuation m + 12s − 12t), and the closing sentence states the transfer the Tau Ceti theorem needs. Recomputed with y² = x³ − 625x over ℤ_(5): 12 + 0 − 12 = 0 < 12. |
| b/C05, manifest sentence | repaired | "No identifier is reused; the predicates Q and S and the radical have the form of the source's statements". |
| b/C06, which targets are headlines | repaired | Conventions, "Formal statements": "The other targets are stated in this README only: they are steps toward these theorems or short consequences of them". |
| a's question on 7C + 56 | answered | AAC26 P5/SA/KeyNumberField.lean (lines 53–57 of the worker's text) bounds max(δ, h(j) − log 1728) by the slope term plus 7·C + 56, as 6.2 says. |

## C01 — Two Checks of Layer 3 are stated for every n and say something only for n ≥ 1

In the third Check of 3.1 (f = X², x = 2^k, "N_f = log 2 against h = k·log 2") the left side of the inequality is (2 − 1 − 1/(n + 1))·k·log 2, which is 0 at n = 0, so the non-separable f violates nothing there; the failure is for n ≥ 1. In the second Check of 3.3 the phrase "an abc-type inequality with exponent 1 + 1/n" is undefined at n = 0, where the inequality reads 0 ≤ rad_F(x) + d_F + C. A reader testing the Checks at the first index finds no content. Add "for n ≥ 1" to both.

## C02 — 9.1 names ℤ_p as Mathlib's `PadicInt`, and 10.2 uses under the same symbol the integers of Tau Ceti's adic completion

9.1 is stated for "ℤ_p (Mathlib `PadicInt`) or the localisation ℤ_(p)". The route of 10.2 says "W is minimal over ℤ_p (Tau Ceti `WeierstrassCurve.IsGlobalMinimal.isMinimal_adicCompletion`)" and "map it to ℤ_p": that ring is the valuation ring of `v.adicCompletion ℚ`, over which `WeierstrassCurve.tamagawaNumberAt` is defined (`TauCeti/AlgebraicGeometry/EllipticCurve/Tamagawa/Product.lean`), and it is not `PadicInt`. Nothing is false, since 10.2 takes from 9.1 only componentCount(s) ≤ ord_p Δ − 1, at ℤ_(p), and `WeierstrassCurve.isTateTerminal_map_iff` transports the stopping condition along any map that reflects divisibility by powers of p. But an implementer who reads 9.1 looks for a passage through `PadicInt` that 10.2 does not need. One clause in 10.2 would do: "ℤ_p here is the ring of integers of the completion of ℚ at p in Tau Ceti's sense".

## N01 — The addition's Lean unit opens with `import Mathlib`, which the supplier's file already has

`additions/covolume-area-integral.lean` begins with `import Mathlib`; `TauCetiRoadmap/EllipticCurvePeriodsAndModularParametrizations/Suggested.lean` imports it on its third line, so the unit needs no import line.

## N02 — A sentence of the Conventions stands apart from its bullet

Under "Routes", the sentence "Where a route is not the source's, the section says so." is a separate indented paragraph after a blank line; it reads as part of no bullet.

## Verified sound

Counts: 13 declarations read (all); 34 README sections read (all), with the Conventions, the scope and the contract lists; 1 addition (unit and Lean) read; 9 source files opened at the cited commit and compared at their locators; 103 Check items of the README and 4 of the addition read, every numerical value recomputed except those listed under "Not verifiable"; 23 cross-roadmap citations checked (table below); 93 library names resolved at the pins, over 30 opened and their statements compared with their use.

Dependency check, as prescribed:

    depcheck: 39 roadmaps, 127 edges, 0 problem(s)

No UPWARD or CYCLE line. Every supplier is on main except TameSzpiro, another author's open pull request that adds a new roadmap.

Headline theorems: 6.2, 7.1, 9.2 and 10.1(a) are stated in `Suggested.lean`; 7.2, 7.3 and 10.1(b) are named in the module docstring as not statable, correctly (no Faltings height at the pins). No padding: nine definitions, each used by a stated theorem; no theorem follows from one library lemma (the half T(W) ∣ N(W) of 9.2 is close to two Tau Ceti criteria, which the README names; the half N(W) ∣ 1728·T(W) is new). No `set_option`, no `lemma`, no sorry'd data, no pull-request number, no machine path. The pull request changes only the package folder.

Elaborated signatures: the 13 elaborated types were compared with the README statements one by one; no binder is lost, and nothing changed since round 1 (`Suggested.lean` is unchanged). No Lean was run in this pass.

Duplication and ownership: searched the pins by object (archimedean part of a height, radical of a field element, tame exponent and conductor, covolume against c₄ and c₆, upper bound for the algorithmic Ogg exponent, T(x, k)); nothing found. Searched the roadmaps on main, the open roadmaps and the board's packages for the tame conductor of an elliptic curve, rad_F, the predicates and the covolume bound: no second owner. The planned names ExplicitConsequencesOfAbcPartII (a target on the board, no README yet), EffectiveAbcInequalities and EffectiveRothRidoutAndSubspaceTheorems are written as planned, which is what they are.

Supplier addition: §1.7 follows 1.6, the last unit of Layer 1 of EllipticCurvePeriodsAndModularParametrizations, in the form of that unit; the supplier's README mentions "1.7" only inside `PS.1.7` and after another roadmap's name. The statement is general, is in neither pinned library nor another roadmap, carries no record line and no gap. Recomputed: F_W of 11a1 is 4z³ − 4z² − 40z − 79; F_W(u²z + r) = u⁶·F_(C•W)(z), so the integral scales by abs(u)⁻⁶·abs(u)⁴ and the right side for C • W is abs(u)² times that for W, as 1.3 there has it; on each half of the parallelogram the Jacobian abs(℘′)² cancels abs(F_W(X))⁻¹, which gives covol = 2·∫. The source's `curveArea` (AAC26 ST/SzpiroConjectureSharp.lean) is also 2·∫, so 10.1(b)'s "the source's height" is right.

### Citations of other roadmaps

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 1.1 | DiophantineApproximationAndTranscendence §0.2 | yes, main | yes | absolute height |
| 4.1 | EllipticCurves §4.1 | yes, main | yes | reduction predicates |
| 4.1(c) | EllipticCurves §4.4 | yes, main | yes | perfect residue field |
| 5.1 | EllipticCurves Layer 4.5a | yes, main | yes | minimal discriminant ideal |
| 7.1 | EllipticCurvePeriodsAndModularParametrizations §1.1 | yes, main | yes | lattice pinned by g₂ = c₄/12, g₃ = c₆/216 |
| 7.1 | EllipticCurvePeriodsAndModularParametrizations §1.7 | the addition of this package | yes | integrable, covol = 2·∫ |
| 7.2 | EllipticCurvePeriodsAndModularParametrizations §5.2 | yes, main | yes | the lattice expression for every elliptic W, invariant under changes of variables |
| 7.2 | ArakelovGeometryAndAbelianHeights §3.1 | yes, main | yes | |
| 8.2 | EllipticCurves Layer 8 | yes, main | yes | minimal pair |
| 8.3 | EllipticCurves Layers 4.5a, 4.5b | yes, main | yes | |
| 9.1, 9.2 | EllipticCurves §4.4 | yes, main | yes | |
| 9.1, 9.2 | TameSzpiro §1.2 | yes, open head | yes | exponent exactly 2 when 2, 3 are units; "None of these statements requires R to be complete" |
| 9.1 | NeronModelsAndSemistableAbelianVarieties §5.3b | yes, main | yes | component count of the symbol, every residue characteristic |
| 9.1 | NeronModelsAndSemistableAbelianVarieties §5.3e | yes, main | yes | v(Δ_min) = f(E) + m − 1, including 2 and 3 |
| 9.1 | NeronModelsAndSemistableAbelianVarieties §5.3g | yes, main | yes | f ≤ 2 + 6v(2), f ≤ 2 + 3v(3) |
| 9.2 | EllipticCurves Layer 8 | yes, main | yes | algorithmic conductor |
| 10.1 | EllipticCurvePeriodsAndModularParametrizations §§2.6, 5.1 | yes, main | yes | Néron lattice of a globally minimal equation; h = −(1/2)·log covol |
| 10.1 | EllipticCurvePeriodsAndModularParametrizations §1.7 | the addition | yes | |
| 10.2 | EllipticCurves §§4.2, 4.4 | yes, main | yes | |
| 10.3 | AnalyticNumberTheoryPartI §3.1c | yes, main | yes | hypotheses hold with ε = 1/k, D = 2k, B = 2^k |
| Scope | TruncatedCountingAndTheAbcConjecture §§2.1, 2.3 | yes, open head | yes | prose only |
| Scope | TameSzpiro §§2.2, 3.1 | yes, open head | yes | prose only |
| addition §1.7 | its own §§1.1, 1.3 | yes, main | yes | |

### Declarations of `Suggested.lean`

No `variable` is in scope; every binder is in the signature.

| declaration | context | instances and values | result |
| --- | --- | --- | --- |
| `archimedeanHeight` | F number field | 1 + i in ℚ(i): (2·log √2)/2 = (log 2)/2; 3/2: log(3/2) | h_∞ of 1.1 |
| `logRadical` | F number field | 1/9: log 6; −1 in ℚ(i): (log 2)/2; x = 0: junk 0 | rad_F of 1.3 |
| `AbcBound` | ε, K real | 1 + 1 = 2: K ≥ 2^(−ε); body equals that of `TauCeti.abcConjecture_iff_nat` | Q |
| `AbcBoundOfDegree` | d, universe u | d = 1: h ≤ (1 + ε)·rad + C; d = 0: vacuous | S |
| `tameExponent` | R a DVR | 11a1 at 11: 1; at 2: 0; y² = x³ − x at 2: 2 | f of 4.1, by Mathlib's classes on `W.minimal R` |
| `tameConductor` | O Dedekind | 11a1: (11); y² = x³ − x: (4); O a field: ⊤ | 𝔣(W) |
| `logMinimalDiscriminant` | `[W.IsElliptic]` | 11a1: 5·log 11 = 11.99 | δ |
| `logTameConductor` | F | 11a1: log 11; y² = x³ + 5⁵: log 900 | φ |
| `szpiro_of_abcBoundOfDegree` | d, m, C ≥ 0, F : Type u | ε = 1/(36m + 41): 6(1 + ε)/(1 − 5ε) = 6 + 1/(m + 1), 6/(1 − 5ε) = (36m + 41)/(6m + 6) ≤ 41/6; 11a1, m = 0: 18.62 ≤ 72.79 + 7C | 6.2 |
| `covolume_periodLattice_ge` | W elliptic over ℂ | y² = x³ − x: 0.1443 ≤ 6.8752; 11a1: 0.0368 ≤ 1.8515 | 7.1 |
| `tameDivisor` | x, k integers | (496, −1728·11⁵): 132; (48, 64): 4; (80, 2¹⁴): 4; k = 0: 1 | T(x, k) |
| `tameDivisor_dvd_conductor_and_conductor_dvd_mul` | E globally minimal, W₀ integral | 11a1: 11 ∣ 11 ∣ 19008; y² = x³ − x: 4 ∣ 32 ∣ 6912; y² = x³ − 2x: 4 ∣ 256 ∣ 6912 | 9.2; W₀ is determined by E, since global minimality gives integrality |
| `modifiedSzpiro_of_abcBound` | 0 < ε < 1/5, K ≥ 1 | 12/(2(1 − 5ε)) = 6/(1 − 5ε); y² = x³ − x: 110592 against at least 6¹² | 10.1(a) |

### README statements

| statement | instances tried | values on each side | result |
| --- | --- | --- | --- |
| 1.1 | 3/2; i; 1 + i | log 2 + log(3/2) = log 3; 0; (log 2)/2 | holds |
| 1.2 | ℚ(i), 2; ℚ(√2), 6; y = 1/2 | 2·log 2; 2·log 2 + log 9 = 2·log 6; 0 | holds |
| 1.3 | 1/9; −1; 2 and −1 | log 6; (log 2)/2 and log 2; log 2 twice | holds |
| 2.1 | d = 0, 1; towers | M₂ = M₁² at d = 0; M₁ = M₂ = 24^160·4; T₂(3) = 256, T₃(0) = 4 | holds |
| 2.2 | 12 − 3 = 9; 1 + 1 = 2; ε = 0, n = 0, 1, 2 | 4 ≤ K·6^(1+ε); equality at 2^(−ε); v₂(b) = 1, 3, 4 | holds |
| 2.3 | x = −1; d = 2, ε = 4; d = 1 both ways | (1 + ε)(log 2 + d_F) + C ≥ 0; 5/2 > 2; log c ≤ (1 + ε)·log rad(abc) + C | holds |
| 3.1 | X² + 1 at 2; X(X − 1); X² at 2^k | log 5; N_f = rad_F; log 2 against k·log 2 | holds; C01 |
| 3.2 | (1, 1); e = 0; all 15 formulas, Φ, Ψ, s⁺ | 3, 108, 4, 4; n + 1; each equal to the source's (AAC26 FS/BuchiProblem.lean, lines 29–86 of the worker's text) | holds |
| 3.3 | reduction; roots (0, −2); X³ − 2; transfer | B = d_F + C′ admissible as C′ ≥ 0; b = (1, −1), E = −2; G = X(X³ − 2)/3 of degree 4; 1/(e(n + 1) + 1) ≤ ε/deg p | holds; the explicit q-values are the source's |
| 4.1 | 11a1 at 2, 3, 11; m = 1 in residue characteristic 3, 2 | (0, 4, 3), (0, 0, 0), (5, 0, 0); v(Δ) ∈ {0} ∪ [2, ∞); terms of valuation ≥ 4, 6, 4, 5 | holds |
| 4.2 | 11a1 at 2, 3, 11 | (12, 6, 6); (0, 0, 3); (0, 0, 5) | holds |
| 4.3 | y² = x³ − x at 2; x³ − 625x at 5 | t = 1 ≤ 1; valuation 0 < 12 | holds |
| 4.4 | f = 2; f = 0, s ≥ 1; [1, −1, 1, 0, 0] at 2 | α ≥ 8s + 4, β ≥ 12s + 6; γ > 24s − 6 against γ ≤ 6s; c₄ = −15, c₆ = −297, Δ = −53, 1 ≤ 4 | holds |
| 4.5 | 11a1 at 2, 3, 11 | 6 ≤ 6; 12 ≤ 12; 0 ≤ 0; 5 ≤ 5 | holds |
| 4.6 | x³ + 5⁵ at 5; x³ + 1 at 2, 3 | 10 = 10; 4, 3 ≤ 22 | holds |
| 5.1 | 11a1; y² = x³ − x | n = log 122023936 = 18.62; (6·log 2, log 4), 4 ∣ 32 | holds |
| 5.2 | 11a1; x³ + 5⁵ | 15.448 + 4.159 = 19.61 ≤ 6.207 + 9.904 + 2.398 + 7.167 = 25.68; 22.16 ≤ 55.51 | holds |
| 5.3 | 11a1 | h(x) = log 4348377 = 15.285, H = 19.44 ≥ 18.62 | holds |
| 6.1 | 11a1, ε = 1/100; c₄c₆ = 0 | 2.95 ≤ 10.50; 4.826 ≤ 7.307; 7.5136 < 8 | holds |
| 6.2–6.4 | m = 0; F = ℚ; (1, 40) | slope 7, 72.79 + 7C; 7(A + 8); T₂(210000), T₂₀₀(41) | hold |
| 7.1 | disc of radius R | (4 + 1/12 + 1/216)·R³ ≤ 5R³; 2π/5 ≥ 1 | holds |
| 7.2 | 11a1; j = 1728 | −3.70 ≤ 26.07; 1728 ≤ 1729·1728 | holds |
| 7.3 | m = 0, 1 | 3/2 and 1; (3m + 8)/(6m + 6) ≤ 4/3; 12 + 0.621 < 13 | holds |
| 8.1 | prime by prime | T(x, 1728) ∈ {6, 12, 18, 36} | holds |
| 8.2 | (496, 20008); (80, 704); x = 0 | 327490944·4 = 1309963776; 450560 ∤ 225280; y² ≤ rad(y)¹⁰ | holds |
| 8.3 | y² = x³ − x; ε = 1/(36m + 41) | u = 2, 4096·27 = 110592; exponents 6 + 1/(m + 1) and ≤ 41/6 | holds |
| 9.1 | x³ − 2x at 2; x³ + 5⁵ at 5 | III, 3 ≤ 9 ≤ 9; II*, 10 ≤ 10 ≤ 10 | holds |
| 9.2 | 11a1; x³ − x; x³ − 2x | 11; 4 ∣ 32; f₂ = 9 − 2 + 1 = 8 | holds |
| 10.1 | n = 0 | K₅ = T₃(150); exponents 36 and 42 | holds |
| 10.2 | 11a1; x³ − x | 5 ≤ 5, 5 ≤ 6; 2 ≤ 6, 2 ≤ 7 | holds |
| 10.3 | k = 1, 2; p ≤ 2^k, a > k | 4n; 30 ≤ 256·26.8; 2k·2^(a/k) ≥ 2a | holds |
| 10.4 | k = 12 | 24^4096·B | holds |

## Not verifiable

- The proofs inside AAC26 of the fifteen explicit bounds q₁–q₁₅ (that each bounds what 3.2 says it bounds): the definitions and the shape of the induction were read; the bounds themselves are the source's computations, as the Conventions say.
- The source's own route to 9.1 at p = 2, 3 (a case analysis by symbol): not read. The README no longer rests on it.
- The 40 cited source files not opened this round; 17 were opened in round 1.
- The numerical values covol ≈ 1.8515 and ϖ² ≈ 6.8752: compared with the supplier's own Checks (1.8515436, −0.3080098) and the lemniscate constant, not recomputed by integration.
- TameSzpiro and TruncatedCountingAndTheAbcConjecture were read at the heads of their open pull requests; neither is on main.

## Source issues

- none

## For the human reviewers

- **Licence.** `AbcBound`, `AbcBoundOfDegree` and `logRadical` in `packages/ExplicitConsequencesOfAbc/Suggested.lean` have, up to names, the bodies of AAC26 statements/AbcInequalityRationals.lean and AbcInequalityFields.lean (repository AndrewVSutherland/alpoge-anon-claude, Apache-2.0).
- **Licence.** README 3.2 restates the fifteen constant functions and two recursions of AAC26 further/statements/BuchiProblem.lean under the names q₁–q₁₅, Φ, Ψ, with the source cited.
- **Scope.** The upper bound of 9.1 and 9.2 at p = 2, 3 now rests on Saito's conductor–discriminant theorem (NeronModelsAndSemistableAbelianVarieties §5.3e); the source proves it by an elementary case analysis.
- **Scope.** 9.1 and 9.2 at p ≥ 5 rest on TameSzpiro §1.2, another author's open pull request, not yet on main.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9d74585782a389f08af305e913fe99047e20392d", "job": "RT-ExplicitConsequencesOfAbc~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
