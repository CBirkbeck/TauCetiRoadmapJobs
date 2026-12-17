<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37605#issuecomment-7823778371 -->
Red team round 2 pass b (claude) of 9d74585

Verdict: accepted

**Source independence:** 6 passages compared with 1 source (10 of its files opened this round, all Lean code without prose), none shared in wording; three definition bodies of `Suggested.lean` coincide in form with the source's statement files (reported to the human reviewers); largest share AAC26, 34 of 34 locators; contents compared with AAC26's folder layout (project 05: AbcPolynomialMethod, DiophantineApplications, ExplicitAbcCorollaries, SzpiroConjecture; project 10: six folders under SzpiroConjecture): independent, the order 1→2→3, 4→5→6→7, 8→9→10 being forced by the needs lines.

**Research link:** The headlines are explicit forms of "abc implies modified Szpiro" (Oesterlé 1988; Szpiro 1990, the references of the pinned Tau Ceti file `TauCeti/AlgebraicGeometry/EllipticCurve/Szpiro.lean`), of the bound of the Faltings height by h(j) (Gaudron–Rémond; Bilu–Parent–Rebolledo, as ArakelovGeometryAndAbelianHeights §5.9 cites them) and of the conductor bounds at 2 and 3 (Serre 1987, as NeronModelsAndSemistableAbelianVarieties §5.3g cites it), as AAC26 (2026) states them. Rests on the README and those roadmaps.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments…") meets the tests of published mathematics, personal mathematics and importance for AAC26, the unrefereed Alpöge–Anonymous–Claude repository (GitHub, commit 91ea0fd), whose statement files and projects 05 and 10 carry the four headlines (files read). Field: number theory. No cited author is the pull request's author. Lowest rung: pinned Tau Ceti (Tate's algorithm, conductor, period lattice).

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. All remarks of round 1 (pass a: one finding, six small corrections, one format note; pass b: six small corrections, one format note) are repaired at this head, and no repair introduced an error: the new outline of 3.3 was recomputed step by step and compared with the source's induction, the new route of 9.1 at p = 2, 3 was checked against the three supplier sections it cites, and the new route of 4.3 was recomputed. The 34 targets and 13 declarations were recomputed again and hold. Two small corrections and one format note, none blocking.

Source independence: 6 passages compared with 1 source (10 of its files opened this round, all Lean code without prose), none shared in wording; three definition bodies of `Suggested.lean` coincide in form with the source's statement files (reported to the human reviewers); largest share AAC26, 34 of 34 locators; contents compared with AAC26's folder layout (project 05: AbcPolynomialMethod, DiophantineApplications, ExplicitAbcCorollaries, SzpiroConjecture; project 10: six folders under SzpiroConjecture): independent, the order 1→2→3, 4→5→6→7, 8→9→10 being forced by the needs lines.

Research link: The headlines are explicit forms of "abc implies modified Szpiro" (Oesterlé 1988; Szpiro 1990, the references of the pinned Tau Ceti file `TauCeti/AlgebraicGeometry/EllipticCurve/Szpiro.lean`), of the bound of the Faltings height by h(j) (Gaudron–Rémond; Bilu–Parent–Rebolledo, as ArakelovGeometryAndAbelianHeights §5.9 cites them) and of the conductor bounds at 2 and 3 (Serre 1987, as NeronModelsAndSemistableAbelianVarieties §5.3g cites it), as AAC26 (2026) states them. Rests on the README and those roadmaps.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments…") meets the tests of published mathematics, personal mathematics and importance for AAC26, the unrefereed Alpöge–Anonymous–Claude repository (GitHub, commit 91ea0fd), whose statement files and projects 05 and 10 carry the four headlines (files read). Field: number theory. No cited author is the pull request's author. Lowest rung: pinned Tau Ceti (Tate's algorithm, conductor, period lattice).

## Round 1 findings, one by one

| round-1 remark | status | witness at this head |
| --- | --- | --- |
| pass a F01 (P2): the one-field statement of 3.3 has no route | repaired | 3.2 now says what each of q₁ … q₁₅ bounds ("q₃(e, H) is the constant of the height comparison …"), and 3.3 has four steps ("The induction statement", "All roots rational, r(g) = 0", "Descent, r(g) ≥ 1", "Transfer to G and to g") with a Check on f = X³ − 2. Recomputed below; it agrees with the source's induction (AAC26 P5/PVR/DescendedBlowupData.lean lines 43–100, Corollaries.lean lines 130–135, Corollaries9.lean lines 24–31 and 130–134, Factorial.lean lines 19 and 71–73, Corollaries11.lean line 972). Applied without the Belyi theorem pass a named; the reason given (one descent step lowers the number of non-rational roots by one; no fixed finite set of critical values is needed) is correct: the source's step returns `aevalNcard g < aevalNcard f`, nothing about a three-point set. |
| pass a C01, pass b C02: binary forms only "planned" | repaired | "Its qualitative form over ℚ … is defined in TruncatedCountingAndTheAbcConjecture §2.1, and §2.3 there (Langevin's theorem) proves that abc is equivalent to it holding for every squarefree F". Both sections read at the open head; the translation F = Y^(e+1)·f(X/Y) recomputed (below). |
| pass a C02: relation to TameSzpiro §§2.2, 3.1 | repaired | "TameSzpiro §§2.2 and 3.1 bound the same height … The two bounds differ and neither replaces the other." Read at the open head: §1.1's row I₀* has g = 6, t = 0, so exponent 6; here 2·6(1 + ε)/(1 − 5ε). |
| pass a C03: 9.1 at p = 2, 3 rests on "the source's proof" | repaired | "Ogg's formula (NeronModelsAndSemistableAbelianVarieties §5.3e), with the number of components … equal to the component count of the symbol … (§5.3b), gives ord_p Δ = f(E) + componentCount(s) − 1. The bounds f(E) ≤ 2 + 6 = 8 over ℚ₂ and f(E) ≤ 2 + 3 = 5 over ℚ₃ (§5.3g)". The needs line and the layer's Dependencies list the three sections; p ∣ c₄ cites `WeierstrassCurve.IsTateTerminal.dvd_c₄` (found at the pin, hypothesis "s is not Iₙ"). |
| pass a C04: 7.1 needs §1.1 and a Tau Ceti lemma | repaired | Needs line: "EllipticCurvePeriodsAndModularParametrizations §§1.1, 1.7; Tau Ceti `WeierstrassCurve.periodLattice`, `WeierstrassCurve.periodLattice_eq_iff_g₂_eq_and_g₃_eq`". The lemma at the pin reads `E.periodLattice = L.lattice ↔ L.g₂ = E.c₄ / 12 ∧ L.g₃ = E.c₆ / 216`, which is the characterisation of §1.1. |
| pass a C05, pass b C01: "exactly twice" in the added §1.7 | repaired | The unit cites Tau Ceti `PeriodPair.weierstrassP_eq_weierstrassP_iff` (at the pin: for z, w off the lattice, ℘(z) = ℘(w) ↔ z − w ∈ L ∨ z + w ∈ L) and Mathlib `ZLattice.covolume_eq_measure_fundamentalDomain`; both are in its needs line. |
| pass a C06: 2^(n+2) ∣ 3^(2^n) − 1 fails at n = 0 | repaired | "b = 3^(2^n) − 1 with n ≥ 1"; n = 1: 8 = 2³; n = 2: 80 = 2⁴·5. |
| pass a N01, pass b N01: contract list | repaired | A script over the contract lines found every listed Mathlib and Tau Ceti name declared in the file its line gives; `pow_dvd_absNorm_algorithmicConductor_iff` is listed; the unused names are gone. |
| pass b C03: 2.2(d) holds by unfolding | repaired | "A sanity check that Q is the library's notion with the constant fixed … asks for no proof of its own." |
| pass b C04: 4.3 applied a global theorem over R | repaired | "Route (the source's). Let ϖ be a uniformizer and suppose t > s. The equation y² = x³ − 27(c₄(W′)/ϖ^(4t))x − 54(c₆(W′)/ϖ^(6t)) … its discriminant 6¹²·Δ(W′)/ϖ^(12t) has valuation m + 12s − 12t < m". Recomputed: −16(4·(−27)³c₄³ + 27·54²c₆²)/ϖ^(12t) = 16·78732·1728·Δ/ϖ^(12t), and 16·78732·1728 = 2176782336 = 6¹². |
| pass b C05: the manifest's "no line reused" | repaired | `sources.toml`: "No identifier is reused; the predicates Q and S and the radical have the form of the source's statements …, which the mathematics forces". |
| pass b C06: which statable targets are headlines | repaired | Conventions, "Formal statements": "The other targets are stated in this README only: they are steps toward these theorems or short consequences of them, not headline theorems." |

No repair introduced an error. One leftover of the repairs is the format note N01 below.

## C01 — 7.1 and 7.2 give, by another route and with a smaller constant, the inequality that ArakelovGeometryAndAbelianHeights §5.9 states, and the README does not say so

A reader of Layer 7 is not told that the bound of the Faltings height by h(j) already has a statement in a roadmap on main, so the two read as two plans of one inequality. ArakelovGeometryAndAbelianHeights §5.9 states h_st(E) ≤ h(j)/12 + 3 in Faltings' normalisation, from a positive lower bound for U(τ) = max(1, abs(j(τ)))·abs(Δ(τ))·(Im τ)⁶ on the fundamental domain. In the notation of EllipticCurvePeriodsAndModularParametrizations §5.2, abs(Δ_W)·covol⁶ = (2π)¹²·abs(Δ(τ))·(Im τ)⁶, so 7.1 is the lower bound (2π)¹²·abs(Δ(τ))·(Im τ)⁶·max(abs(j), abs(j − 1728)) ≥ 1, which gives U ≥ (2π)⁻¹²/1729; and 7.2 at a semistable equation, where δ(W) = h_fin(j), reads h_st(E) = h_Fal(E/F) ≤ h(j)/12 + (log 1729)/12 ≈ h(j)/12 + 0.62. The two statements differ (7.2 is about h_Fal(E/F) of any equation, with δ(W) in place of h_fin(j); §5.9 is about the stable height), so neither replaces the other, as with TameSzpiro §3.1. I checked the consistency at τ = i: log((2π)¹²·Δ(i)) ≈ 22.05 − 6.33 = 15.73 and log 1728 ≈ 7.45, so the product is about e^23 ≥ 1. One sentence in "Scope and ownership", beside the one on TameSzpiro, would do: that §5.9 there bounds the stable height by h(j)/12 + 3, that 7.2 bounds h_Fal(E/F) by (δ(W) + h_∞(j) + log 1729)/12 and agrees with it, with the constant (log 1729)/12, when W is semistable.

## C02 — The Dependencies of Layers 7 and 10 omit supplier sections that the needs lines of their sections list

A reader who takes a layer's Dependencies as the list of what the layer consumes misses a supplier. Layer 10's Dependencies read "Layers 7–9; EllipticCurves §4.2; AnalyticNumberTheoryPartI §3.1c", while the needs line of 10.1 lists EllipticCurvePeriodsAndModularParametrizations §§1.7, 2.6, 5.1 and that of 10.2 lists EllipticCurves §4.4. Layer 7's Dependencies list §§1.7, 5.2 of that roadmap, while the needs line of 7.1 now lists §§1.1, 1.7. Add the missing sections to the two Dependencies lines. (In Layer 4, "Tau Ceti's divisibility of minimal models" is no longer an input of 4.3, whose route is now direct; it may go.)

## N01 — In the descent step of 3.3, "Every critical value of p is a simple root of g⁺, so g⁺∘p = p′·G" gives a reason that is not the one that makes p′ divide

At a root z of p′ of multiplicity k, p − p(z) vanishes to order k + 1 at z, so g⁺∘p vanishes there to order at least k + 1 ≥ k: that is why p′ divides g⁺∘p (at p = X³ − 2: order 3 against the double root of p′). Simplicity of the roots of g⁺ is what makes G squarefree. A half-sentence would make the step checkable as written.

## The adversarial pass: `Suggested.lean` (13 declarations)

No Lean was run in this pass; the elaborated types are the worker's `#check @name` output for the 13 declarations at this head (the file is unchanged since round 1), each compared with its README statement. No section variable is used (`universe u` only), so no binder can be lost.

| declaration | context | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- | --- |
| `archimedeanHeight` (1.1) | `{F} [Field F] [NumberField F]` | x = 1 + i in ℚ(i); x = 3/2 in ℚ | (2·log √2)/2 = (log 2)/2; log(3/2) | is h_∞ | none |
| `logRadical` (1.3) | same | x = −1 in ℚ, ℚ(i); x = 1/9; x = 0 | log 2; (log 2)/2; log 6; infinite support, value 0 (stated junk) | is rad_F | none |
| `AbcBound` (2.2) | none | 1 + 1 = 2; ε = 0 | 2 ≤ K·2^(1+ε) gives K ≥ 2^(−ε); fails for every K at b = 3^(2^n) − 1 | is Q(ε, K); body is the inner statement of `TauCeti.abcConjecture_iff_nat` (read at the pin) | none |
| `AbcBoundOfDegree` (2.3) | `universe u`, F : Type u | d = 1, x = 1/9; d = 0 | log 9 ≤ (1 + ε) log 6 + C; no field of degree 0, vacuous | is S(d, ε, C) | none |
| `tameExponent` (4.1) | DVR R, fraction field K | 11a1 at 11, 2; y² = x³ − x at 2 | 1, 0; 2 | is f | none |
| `tameConductor` (5.1) | Dedekind O | 11a1; y² = x³ − x over ℤ | (11); (4) | is 𝔣(W) | none |
| `logMinimalDiscriminant` (5.1) | `[W.IsElliptic]` | 11a1 | 5·log 11 | is δ(W) | none |
| `logTameConductor` (5.1) | none on W | 11a1 | log 11 | is φ(W) | none |
| `szpiro_of_abcBoundOfDegree` (6.2) | `AbcBoundOfDegree.{u}`, F : Type u, `hF` | m = 0; 11a1 | ε = 1/41, slope 7; 18.62 ≤ 16.79 + 56 + 7C | true as typed; ↑m, ↑d casts as in the README | none |
| `covolume_periodLattice_ge` (7.1) | Tau Ceti lattice, Lebesgue covolume | y² = x³ − x; 11a1; scaling u | 0.144 ≤ 6.875; 0.0368 ≤ 1.8515; both sides × abs(u)² | true | none |
| `tameDivisor` (8.1) | none | (496, −1728·11⁵); (48, 64); (0, k); k = 0 | 132; 4; rad(k)²; 1 (stated junk) | is T(x, k) | none |
| `tameDivisor_dvd_conductor_and_conductor_dvd_mul` (9.2) | E globally minimal, W₀ over ℤ | 11a1; y² = x³ − x; y² = x³ − 2x | 11 ∣ 11 ∣ 19008; 4 ∣ 32 ∣ 6912; 4 ∣ 256 ∣ 6912 (equality at 2) | true | none |
| `modifiedSzpiro_of_abcBound` (10.1(a)) | 0 < ε < 1/5, K ≥ 1 | y² = x³ − x; ε → 1/5 | 110592 ≤ 6¹²·(K·1152^(1+ε))^(6/(1−5ε)); exponent → ∞ | true; B¹² written out correctly | none |

Padding: none (nine definitions, each used by one of the four theorems; four theorems, each a headline). Headlines: 6.2, 7.1, 9.2, 10.1(a) are stated; 7.2, 7.3, 10.1(b) are named in the module docstring as not statable for want of the Faltings height, and the pinned Mathlib and Tau Ceti have no declaration of it (searched by object: the only hits for "Faltings" in the pinned Tau Ceti are bibliography and commentary lines, no definition).

## The adversarial pass: README targets (34)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 | 3/2; i; 1 + i | log 2 + log(3/2) = log 3; 0 + 0; (log 2)/2 against (log 2)/4 without multiplicity | holds | none |
| 1.2 | m = 2 in ℚ(i); m = 6 in ℚ(√2); y = 1/2 | 2·log 2; 2·log 2 + log 9 = 2·log 6; 0 | holds | none |
| 1.3 | 1/9; −1 over ℚ, ℚ(i); x and 1 − x at x = 2 | log 6, log 9; log 2, (log 2)/2; log 2 both | holds | none |
| 2.1 | T₂(3), T₃(0); d = 0, 1 | 256, 4; M₂ ≤ M₁² = (d+3)!^(160(d+1))(n+2)^(2(d+1)) | holds | none |
| 2.2 | 12 + (−3) = 9; 1 + 1 = 2; ε = 0 | 4 ≤ K·6^(1+ε); equality at K = 2^(−ε); unbounded quotient for n ≥ 1 | holds | none |
| 2.3 | d = 1; ε = 4, d = 2; x = −1 | (e) both directions through 1.3(c) and 2.2(c); 5/2 > 2; (1 + ε)(log 2 + d_F) + C ≥ 0 | holds | none |
| 3.1 | f = X² + 1, x = 2; f = X(X − 1); f = X² | log 5; N_f = rad_F; k·log 2 against log 2 | holds | none |
| 3.2 | (1, 1); e = 0; against the source | 3, 108, 4, 4; Φ₀ = n + 1; q₆, q₇, Φ₀, Ψ₀ = q₈, q₉ equal the source's definitions (Corollaries9.lean lines 24–31, Factorial.lean line 19) | holds | none |
| 3.3 reduction | C′ ≥ 0 | C′ ≤ (1 + δ)C′, B = d_F + C′ | holds | none |
| 3.3 all roots rational | roots (0, −2); general m | b = (1, −1), E = −2; A/C = 1 + O(X^(1−m)); (deg A)/(1 + ε′) ≥ deg A − ε with ε′ = ε/(deg A + 1); rad + B ≥ 0 from h ≥ 0 | holds | none |
| 3.3 descent | f = X³ − 2; multiplicities | g⁺ = X(X + 2), G = X(X³ − 2)/3, deg 4; order of G at a root = μ(k + 1) − k ≥ 1, so G and g⁺∘p have the same roots | holds | N01 |
| 3.3 transfer | deg p ≤ e | 1/(e(n+1) + 1) < ε/deg p; deg p·(deg g⁺ − 1) = deg G − 1; a zero of p′(x) is a zero of G(x) off the denominators, since g⁺∘p divides a power of G | holds | none |
| 4.1 | 11a1 at 2, 3, 11; y² = x³ − x at 2; v(Δ) = 1 additive | (m, α, β, f) = (0, 4, 3, 0), (0, 0, 0, 0), (5, 0, 0, 1); (6, 4, ∞, 2); residue characteristic 3: v(Δ) ∈ {0} ∪ [2, ∞); characteristic 2: four terms of valuation ≥ 4, 6, 4, 5 | holds | none |
| 4.2 | 11a1 at 2, 3, 11 | (12, 6, 6), (0, 0, 3), (0, 0, 5): minimum twice | holds | none |
| 4.3 | y² = x³ − x at 2; y² = x³ − 625x at 5 | t = 1 = s; t = 1 > 0 and not minimal | holds | none |
| 4.4 | f = 2, 1, 0; 11a1 at 2, 3, 11; [1, −1, 1, 0, 0] at 2 | failure forces α ≥ 8s + 4, β ≥ 12s + 6; γ > 24s − 6 against γ ≤ 6s; 7 ≤ 11, 1 ≤ 4, 1 ≤ 1; c₄ = −15, c₆ = −297, Δ = −53, 1 > 0 without 4s | holds | none |
| 4.5 | 11a1 at 2, 11, 3 | 6 ≤ 6, 5 ≤ 5, 12 ≤ 12, 0 ≤ 0 | holds | none |
| 4.6 | y² = x³ + 5⁵; y² = x³ − x; 432, 64 | 10 = 10; 6 ≤ 22; 432 ∣ 6⁴, 64 ∣ 6⁶ | holds | none |
| 5.1 | 11a1; y² = x³ − x | 5·log 11, log 11, log 122023936; 6·log 2, log 4; 4 ∣ 32 | holds | none |
| 5.2 | 11a1; y² = x³ + 5⁵ | 15.448 + 4.159 = 19.61 ≤ 25.68; 22.16 ≤ 55.51 | holds | none |
| 5.3 | 11a1; j = 1728 | H = 15.29 + 4.16 = 19.45 ≥ 18.62; h_fin(j) = 5·log 11 = δ; 0 ≤ δ | holds | none |
| 6.1 | both cases; 11a1, ε = 1/100 | 1 − 5(1 + ε)/6 = (1 − 5ε)/6; 7.5136 < 8; 4.826 ≤ 7.307; 2.95 ≤ 10.50 | holds | none |
| 6.2 | m = 0; general m | 6(36m + 42)/(36m + 36) = 6 + 1/(m+1); (36m + 41)/(6m + 6) ≤ 41/6 < 7 | holds | none |
| 6.3 | F = ℚ; Σ = {11} | 56 ≤ 56(1 + D_F); φ ≤ (2/d)·Σ log N(v) | holds | none |
| 6.4 | (d, m) = (1, 0) | T₂(210000), T₂₀₀(41), M₂ = (d+3)!^160·(36m + 42)² | holds | none |
| 7.1 | disc of radius S^(1/6); τ = i | (4 + 1/12 + 1/216)R³ ≤ 5R³, 2π/5 ≥ 1; e^23 ≥ 1 | holds | C01 |
| 7.2 | 11a1; j = 1728 | −3.70 ≤ 26.08; max(abs j, abs(j − 1728)) ≤ 1729·max(1, abs j) | holds | C01 |
| 7.3 | m = 0, 1 | (m + 3)/(2(m + 1)) = 1/2 + 1/(m+1); (3m + 8)/(6m + 6) ≤ 4/3; 12 + 0.622 < 13 | holds | none |
| 8.1 | (496, −1728·11⁵); (x, 1728) | 132; divides 36 | holds | none |
| 8.2 | (496, 20008); (3, 0); (80, 704); x = 0, y = 0 | 327490944·4 = 1309963776; 27 ≤ 9⁵; 450560 ∤ 225280; y² ≤ rad(y)¹⁰, abs(x)³ ≤ rad(x)⁹ | holds | none |
| 8.3 | y² = x³ − x; 8.1(c) on (c₄/u⁴, 1728Δ/u¹²) | u = 2, 4096·27 = 110592 = 48³; T divides 36·T(W) | holds | none |
| 9.1 | y² = x³ − 2x at 2; y² = x³ + 5⁵ at 5 | 3 ≤ 9 ≤ 9; 10 ≤ 10 ≤ 10; f + cc − 1 ≤ cc + 7, cc + 4 | holds | none |
| 9.2 | 11a1; 32a; 256 | 11; 4 ∣ 32 ∣ 6912; f₂ = 8 | holds | none |
| 10.1 | n = 0; ε = 1/(n+6) | 6(n + 7)/(n + 1) = 6 + 36/(n+1); K₅^36·(36N)^42 | holds | none |
| 10.2 | 11a1; 32a; Iₙ | 5 ≤ 5, 5 ≤ 6; 2 ≤ 6, 2 ≤ 7; max(1, n) | holds | none |
| 10.3 | k = 1, 2; p ≤ 2^k, a > k | 4n; 30 ≤ 256·√720; 2k·2^(a/k) ≥ 2a | holds | none |
| 10.4 | k = 12 | 24^4096·B | holds | none |
| Summary, four headline bullets | each against 6.2, 7.1–7.3, 10.1, 9.2 | hypotheses C ≥ 0, 0 < ε < 1/5, K ≥ 1, "globally minimal" all present | agree | none |
| addition §1.7 | y² = x³ − x; 11a1; scaling; x = t − b₂/12 | 4z³ − 4z, ϖ² = 6.8752; b₂ = −4, b₄ = −20, b₆ = −79; abs(u)⁶·abs(u)⁻⁴ = abs(u)²; 4t³ − (c₄/12)t − c₆/216 | holds | none |
| Scope, binary forms | f of degree e, x = s/t | rad(t·t^e·f(s/t)) counts p ∣ t and p with ord_p f(x) > 0; r − 2 = e − 1 | holds | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 1.1 | DiophantineApproximationAndTranscendence §0.2 | yes (main) | yes | absolute height |
| 4.1 | EllipticCurves §4.1, §4.4 | yes (main) | yes | reduction predicates; algorithmic exponent |
| 5.1, 8.3 | EllipticCurves Layers 4.5a, 4.5b | yes (main) | yes | minimal discriminant ideals; global minimal equations over ℤ |
| 8.2, 9.2 | EllipticCurves Layer 8 | yes (main) | yes | minimal pairs; algorithmic conductor |
| 7.1 | EllipticCurvePeriodsAndModularParametrizations §1.1 | yes (main) | yes | lattice pinned by g₂ = c₄/12, g₃ = c₆/216 |
| 7.1, 10.1 | EllipticCurvePeriodsAndModularParametrizations §1.7 | this package's addition | yes | next free id after 1.6; no bare "§1.7" in that README (each occurrence follows another roadmap's name) |
| 10.1 | EllipticCurvePeriodsAndModularParametrizations §§2.6, 5.1 | yes (main) | yes | `neronLattice_eq_of_isGlobalMinimal`; h_Fal(E/ℚ) = −(1/2)·log covol |
| 7.2 | EllipticCurvePeriodsAndModularParametrizations §5.2 | yes (main) | yes | the lattice expression, for every equation |
| Conventions, 7.2 | ArakelovGeometryAndAbelianHeights §3.1 | yes (main) | yes | the Faltings height |
| 9.1, 9.2, 10.2 | EllipticCurves §4.4 | yes (main) | yes | the reduction symbol of Tate's algorithm, its component count m and the algorithmic exponent v(Δ) − m + 1, residue field perfect; §4.4 is stated over a Henselian ring, and over ℤ_(p) the uses rest on the Tau Ceti declarations the sections name, which ask only for a perfect residue field |
| 9.1, 9.2 | TameSzpiro §1.2 | yes (open head, a new roadmap) | yes | perfect residue field, 2 and 3 units, not complete; d_s + 1 − component count = 2 on the additive rows |
| 9.1 | NeronModelsAndSemistableAbelianVarieties §5.3b | yes (main) | yes | m equals the component count of Tate's symbol on a minimal equation, every residue characteristic; complete, perfect residue field |
| 9.1 | NeronModelsAndSemistableAbelianVarieties §5.3e | yes (main) | yes | v(Δ_min) = f(E) + m − 1, including 2 and 3 |
| 9.1 | NeronModelsAndSemistableAbelianVarieties §5.3g | yes (main) | yes | f(E) ≤ 2 + 3v(3), f(E) ≤ 2 + 6v(2) |
| 10.2 | EllipticCurves §4.2 | yes (main) | yes | E₀ |
| 10.3 | AnalyticNumberTheoryPartI §3.1c | yes (main) | yes | τ(n) ≤ D^B·n^ε under the two local conditions; D = 2k, B = 2^k, ε = 1/k satisfy them |
| Scope | TruncatedCountingAndTheAbcConjecture §§2.1, 2.3 | yes (open head) | yes | neighbour, prose only |
| Scope | TameSzpiro §§2.2, 3.1 | yes (open head) | yes | neighbour, prose only |
| addition §1.7 | its own §§1.1, 1.3; Mathlib and Tau Ceti names | yes (main; pins) | yes | all six library names found at the pins |

## The dependency check

    depcheck: 39 roadmaps, 127 edges, 0 problem(s)

No UPWARD or CYCLE line.

## Ownership

Searched by object in the roadmaps on main and at the open heads: abc over number fields (only TruncatedCountingAndTheAbcConjecture, over ℚ and qualitative, cited); "Szpiro" (EllipticCurves Layer 8 and TameSzpiro, both cited; in ArakelovGeometryAndAbelianHeights and HeightsRationalPointsAndObstructions the hits are an author's name); the conductor bound 2 + ord_p 1728 (no other statement); the Faltings height against h(j) (ArakelovGeometryAndAbelianHeights §5.9: C01). The planned roadmaps the README names (ExplicitConsequencesOfAbcPartII, EffectiveAbcInequalities, EffectiveRothRidoutAndSubspaceTheorems) are on main nowhere, are no open pull request and no board package; the README says "planned under the name" each time and gives them no ownership.

## Verified sound

- Declarations read: 13 of 13, each against its README section and its elaborated type.
- Targets read: 34 of 34, with the Summary, the Conventions, the worked examples, the scope lists and the contracts; every Check recomputed (103 Check lines; the two numerical values under "Not verifiable" excepted).
- Locators verified this round: 10 AAC26 files opened for the repaired sections (P5/PVR DescendedBlowupData, Corollaries, Corollaries6, Corollaries9, Corollaries11, Factorial, CNePolynomial, Corollaries4, QualitativeNaturalAbcCondition, ExplicitConstantsFormLamIdentity read at their declarations); each holds what 3.3 cites it for. The other locators were verified in round 1 and their sections did not change.
- Sibling and supplier citations checked: 19 rows above, each opened on main or at the open head.
- Library declarations: every name of the two contract lists found in its file at the pin; the statements of `IsGlobalMinimal.dvd_six_of_pow_dvd`, `IsTateTerminal.dvd_c₄`, `IsTateTerminal.pow_componentCount_add_one_dvd_Δ`, `ReductionSymbol.componentCount`, `index_nonsingularReduction_le_componentCount`, `rootMultiplicity_mul_logHeight₁_le`, `criticalValues`, `abcConjecture_iff_nat`, `periodLattice_eq_iff_g₂_eq_and_g₃_eq`, `weierstrassP_eq_weierstrassP_iff` and the three conductor divisibility lemmas read and found to say what the routes use.
- The supplier addition: placed at the end of Layer 1 of its supplier with the next free id, in the form of the last unit; no gap, no record line, no source line; its statement follows from the sections and declarations its needs line cites; its Lean statement uses the supplier's own `periodLattice`.
- Policy: no pull-request number, no process narrative, no `lemma`, no `set_option`, no sorry'd data, no machine path; the pull request changes only the package folder.

## Not verifiable

- The explicit values of q₁ … q₁₅ as sufficient for the steps they are assigned to: the README leaves them to the source (Conventions, "Routes"); I checked that each is the source's definition and that the roles stated are the roles in the source's proof, not that each value suffices.
- The source's own proof of 9.1 at p = 2, 3 (a case analysis in Lean): not read; the README's route goes through the supplier sections instead, which were read.
- The numerical values 1.8515 and −0.3080 for 11a1: consistent with the supplier's own checks (§5.1 there) and with the product of the two periods; not recomputed from an integral.
- No Lean was run in this pass: elaboration rests on the worker's elaborated signatures at this head.
- TameSzpiro and TruncatedCountingAndTheAbcConjecture were read at the heads of their open pull requests; neither is on main.

## Source issues

- none

## For the human reviewers

- **Licence.** `AbcBound`, `AbcBoundOfDegree` and `logRadical` in `packages/ExplicitConsequencesOfAbc/Suggested.lean` have, up to renamed identifiers, the bodies of AAC26 statements/AbcInequalityRationals.lean and AbcInequalityFields.lean (AndrewVSutherland/alpoge-anon-claude, Apache-2.0); the manifest now says so.
- **Licence.** README 3.2 gives the fifteen constant formulas and two recursions of AAC26 further/statements/BuchiProblem.lean in the roadmap's notation; 3.3 now outlines the source's induction step by step in its own words.
- **Scope.** The constants 7C + 56 (for h(j), n(W)), 7(A + 8), (4/3)C + 13, the statements on Tau Ceti's conductor and period lattice, and the route of 9.1 at p = 2, 3 are the roadmap's variants; AAC26 has 72, 12, 15 and its own definitions and proof.
- **Scope.** Sections 9.1 and 9.2 at p ≥ 5 rest on TameSzpiro §1.2, an open pull request of another author, not on main and not in the merge order.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9d74585782a389f08af305e913fe99047e20392d", "job": "RT-ExplicitConsequencesOfAbc~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
