# Review of ExplicitConsequencesOfAbc (pull request #7171 at 7562b7c)
**Verdict:** accepted

**Summary.** Accepted; there are no findings. I recomputed every Check, worked example and constant of the sampled sections and of the headlines (6.2, 7.1–7.3, 9.2, 10.1). All of them hold. The four `Suggested.lean` theorems state what their README sections state. The supplier addition, EllipticCurvePeriodsAndModularParametrizations §1.7, is correct and placed and numbered by the rule. There are three small corrections: a locator in 8.1 that names a file without T(W), a Conventions sentence that misdescribes 3.3, and the description's summary of the Faltings-height bounds. There is one format note; none of these blocks. For the humans there is one licence fact: four definitions are adapted from the Apache-2.0 source.

## C01 — The first locator of 8.1 names a source file that does not contain T(W)

The locator of 8.1, line 698, reads "(AAC26, ST/SzpiroConjecture.lean (the divisor T(W)); …)". `statements/SzpiroConjecture.lean` defines the tower, the two constants, the minimal-discriminant and tame-conductor sums, the conductor through Tate forms, `sizeRoot` and the statement, but no divisor T(W). A reader who opens it finds nothing. The divisor, the product over the primes of |k| of p or p² according as p divides x, is defined in `P10/MD/WeierstrassCurveHeightOneSpectrum.lean`, which 8.2 already cites. Replace the first locator by "P10/MD/WeierstrassCurveHeightOneSpectrum.lean (the divisor T(W))".

## C02 — The Conventions class every target left out of `Suggested.lean` as a step toward the headlines or a short consequence of them; the reduction of 3.3 is neither

The "Formal statements" bullet (line 36) says the other targets "are steps toward these theorems or short consequences of them". No *Needs:* line or Dependencies paragraph of Layers 4–10 cites Layer 3. The one-field statement of 3.3 is a long induction on the non-rational roots, not a short consequence. So a reader is not told the real reason why the S ⇒ P reduction, Part II's input, is absent from the Lean file. The reduction is statable at the pins: P(C), N_f, D_pol and C_pol need only finite sums like `logRadical` and natural-number recursions. Either repair would do:

- state the reduction of 3.3 in `Suggested.lean` with the definitions of 3.1–3.2 it needs; or
- say that Layer 3 is a separate branch, used by no later layer and kept in the README for Part II.

## C03 — The description's summary gives the Faltings height the wrong slope through "likewise", and counts one supplier section as several

The summary block reads "slope 6 + 1/(m+1) for the minimal discriminant and h(j) over number fields (`szpiro_of_abcBoundOfDegree`), likewise for the Faltings height". The head's 7.3 has slope 1/2 + 1/(m+1), and `Suggested.lean` states no Faltings-height bound; its module docstring says why. The sentence would read: "…, and slope 1/2 + 1/(m+1) for the Faltings height (in the README only, the Faltings height being absent at the pins)". The paragraph on supplier additions says "new sections at the end of a layer". The change adds one section, EllipticCurvePeriodsAndModularParametrizations §1.7, with its one declaration.

## N01 — `tameExponent` has no Check against its plausible wrong reading on the given equation

A Check in 4.1 would tell the definition apart from that reading. The equation y² = x³ − 625x over ℤ_(5) is not minimal (the non-example of 4.3). Its minimal model y² = x³ − x has good reduction at 5, so f = 0. Reading Mathlib's predicates off the given equation would give 2, since each predicate includes minimality.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
| --- | --- | --- | --- |
| 1.1 h = h_fin + h_∞ | x = 3/2; x = 1 + i in ℚ(i) | log 2 + log 1.5 = log 3 = h(3/2); h_∞(1+i) = ½ log 2, ¼ log 2 without multiplicity | holds; Check separates the multiplicity |
| 1.2(a), (b) | ℚ(√2), m = 6; y = 1/2 | 2 log 2 + log 9 = log 36 = 2 log 6; left side of (b) 0 = d·h_fin(2) | holds; AAC26 HeightOneSpectrumLog proves m = 6 |
| 1.3 rad_F | x = 1/9; x = −1 over ℚ, ℚ(i); x = 2 | log rad 72 = log 6 (log 3 without x − 1); ½ log 2 ≤ log 2; log 2 attained | holds |
| 2.1 towers, C₂ ≤ C₁ | d = 0, 1; n = 0 | T₂(0) = 2, T₃(0) = 4; d = 0: M₂ = M₁² ≤ 2^M₁; K′, A₅ match AAC26 tower files | holds |
| 2.2(b), (c) | 1 + 1 = 2; 12 + (−3) = 9 | K ≥ 2^(−ε); 4 ≤ K·6^(1+ε) gives 12 ≤ 3K·6^(1+ε) | holds for all real ε, K |
| 2.3(c), (e) | ε = −1; d = 1; d = 2, ε = 4 | (1+ε)D_F/d ≤ A·D_F; D_ℚ = 0; x = a/c: log c ≤ C + (1+ε) log rad(abc) | holds |
| 3.2 q₁–q₁₅, Φ, Ψ | (1,1); e = 0 | q₁ = 3, q₂ = 108, q₄ = q₆ = 4; D_pol(0,H,n) = n + 1 | all equal AAC26 FS/BuchiProblem.lean lines 29–98 |
| 3.3 reduction, X³ − 2 | f = X³ − 2 | g⁺ = X(X+2); G = X(X³−2)/3, degree 4 = 3·1 + 1; b = (1,−1), E = −2 | holds; C = C′(d, D_pol) + C_pol as source |
| 4.1(b) f ≤ m at m = 1 | residue char 3, 2 | char 3: v(Δ) ∈ {0} ∪ [2, ∞); char 2: v(Δ) ≥ 4 | holds |
| 4.3 t ≤ s | y² = x³ − 625x at 5; y² = x³ − x at 2 | t = 1 > s = 0 (not minimal); t = 1 ≤ s = 1 | holds; u = ϖ^t/6 gives m + 12s − 12t |
| 4.4 γ + b ≤ α + β + f + 4s | 11a1 at 2, 3, 11; 53a1 at 2 | 7 ≤ 11; 1 ≤ 4; 1 ≤ 1; 1 against α+β+f = 0 | holds; 4s needed; f = 2 case forces t ≥ 2s+1 |
| 4.5 (i)–(iii) | 11a1 at 2, 11, 3 | 6 ≤ 6; 5 ≤ 5; 12 ≤ 12; 0 ≤ 0 | holds; matches AAC26 JInvHxdef |
| 4.6 m ≤ 5f + 12s | y² = x³ + 5⁵ at 5; y² = x³ + 1 at 2, 3 | 10 = 10; 4 ≤ 22; 3 ≤ 22 | holds |
| 5.1 δ, φ | 11a1; y² = x³ − x | 5 log 11, log 11; 6 log 2, log 4; tame 4 against algorithmic 32 | holds; AAC26 TwoCubic line 152 |
| 5.2(a) | 11a1 | 15.448 + 4.159 = 19.61 ≤ 6.207 + 9.904 + 2.398 + 7.167 = 25.68 | holds; equality at 31, 41, 61 |
| 5.3 | 11a1 | H = 15.285 + 4.159 = 19.44 ≥ n = 18.62; h_fin(j) = 5 log 11 = δ | holds |
| 6.1 | 11a1, ε = 1/100, B′ = 0 | 0.1583·18.62 = 2.95 ≤ 1.01·10.40 = 10.50; c₄c₆ = 0: 4.826 ≤ 7.307 | holds |
| 6.2 headline, Lean | m = 0; 11a1 | 6(1+ε)/(1−5ε) = (36m+42)/(6m+6) = 7; 18.62 ≤ 72.79 + 7C | holds; signature equals README |
| 6.3 | (a), (b), F = ℚ | 56 ≤ 56(1 + D_F); 7φ ≤ (14/d)Σ_Σ log N(v) | holds; forms of AAC26 SzpiroIndex |
| 6.4 | C₂(d, 36m+40); A₅(1,40); C₅(1,40) | M₂ = ((d+3)!)^160(36m+42)²; T₂(210000); T₂₀₀(41) | holds; = AAC26 SzpiroConjectureSharp constant |
| 7.1 headline, Lean | y² = x³ − x; 11a1 | 6.875 ≥ 0.144; 1.8515 ≥ 0.0368; disc gives 2π/5 ≥ 1 | holds; both sides scale by abs(u)² |
| 7.2 | 11a1; j = 1728 | −3.70 ≤ 26.08; max(abs j, abs(j − 1728)) = 1728 ≤ 1729·1728 | holds; AAC26 TwoCubic line 158 |
| 7.3 | m = 0, 1 | slope 3/2; (12/11)/(12/11) = 1; constant 12 + 0.62 < 13 | holds |
| 8.1 T(x, k) (C01) | T(496, −1728·11⁵), T(48,64), T(3,27), T(0,12) | 132, 4, 9, 36; same values from `tameDivisor` by kernel `decide` | holds; locator wrong |
| 8.2(a) | (496, 20008); (80, 704) | 4·327490944 = 1309963776; 450560 ∤ 225280 | holds; non-minimal pair fails as stated |
| 8.3(a) | y² = x³ − x | u = 2, 4096·27 = 110592 = 48³ = 1728·64 | holds |
| 9.1 | y² = x³ − 2x at 2; y² = x³ + 5⁵ at 5 | 3 ≤ 9 ≤ 9; 10 ≤ 10 ≤ 10; AAC26 bounds at 2, 3 = m + 1 + ord 1728 per symbol | holds |
| 9.2 headline, Lean | 11a1; y² = x³ − x; y² = x³ − 2x | N = 11 = T; 32 ∣ 6912; f₂ = 8 = 2 + 6 | holds |
| 10.1(a) headline, Lean | n = 0; y² = x³ − x | B¹² = 6¹²K₅³⁶(36N)⁴²; 110592 ≤ B(ε,K,32)¹² | holds; exponent 6 + 36/(n+1) |
| 10.2, 10.4 | 11a1; y² = x³ − x; II* at 5 | c₁₁ = 5 ≤ d(11⁵) = 6; 2 ≤ 7; c₅ = 1 ≤ 10; B ≥ 6 | holds |
| 10.3 | k = 1; k = 2, n = 720 | d(n) ≤ 4n; 30 ≤ 256·26.8; local factors for D = 2k, B = 2^k | holds |
| 3.3 (C02) | Needs lines of Layers 4–10 | no citation of 3.1–3.3 | sentence of line 36 inaccurate |
| §1.7 addition | y² = x³ − x; 11a1; scaling u | 6.8752; F_W = 4z³ − 4z² − 40z − 79, 1.8515; abs(u)⁶·abs(u)⁻⁴ | holds; disc F_W = 16Δ |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 1.1 | DiophantineApproximationAndTranscendence §0.2 | main | yes | absolute height, independent of the field |
| 4.1 | EllipticCurves §4.1, §4.4 | main | yes | local minimal discriminant; algorithmic Ogg exponent |
| 5.1, 8.3 | EllipticCurves Layers 4.5a, 4.5b | main | yes | global minimality; u = ±1 over ℤ |
| 8.2, 9.2 | EllipticCurves Layer 8 | main | yes | minimal pair; algorithmic conductor |
| 10.2 | EllipticCurves §4.2 | main | yes | E₀ |
| 7.1 | EllipticCurvePeriodsAndModularParametrizations §1.1 | main | yes | g₂ = c₄/12, g₃ = c₆/216 |
| 7.1, 10.1 | EllipticCurvePeriodsAndModularParametrizations §1.7 | this change's addition | yes | covol = 2∫ abs(F_W)⁻¹, integrable |
| 10.1 | EllipticCurvePeriodsAndModularParametrizations §§2.6, 5.1 | main | yes | Néron lattice; h = −½ log covol |
| Conventions, 7.2 | EllipticCurvePeriodsAndModularParametrizations §5.2 | main | yes | lattice expression for every W |
| Conventions, 7.2 | ArakelovGeometryAndAbelianHeights §3.1 | main | yes | Faltings height |
| 9.1 | EllipticCurves §4.4 | main | yes | symbol type and component count m; §4.4 assumes a Henselian DVR with perfect residue field: ℤ_p fits, ℤ_(p) via the map to ℤ_p |
| 9.1, 9.2 | TameSzpiro §1.2 | open, at its head | yes | exponent 2 at additive reduction, R not complete |
| 9.1 | NeronModelsAndSemistableAbelianVarieties §§5.3b, 5.3e, 5.3g | main | yes | component count; Ogg's formula; f ≤ 8, 5 |
| 10.3 | AnalyticNumberTheoryPartI §3.1c | main | yes | τ(n) ≤ D^B n^ε from local factors |
| §1.7 (addition) | its own §§1.1, 1.3 | main | yes | pinned lattice; scaling law for the Check |

- Downstream use: 6.2 (summary headline 1, `szpiro_of_abcBoundOfDegree`), 8 clauses: F of degree d → Mathlib `NumberField`, `finrank`; W elliptic → Mathlib `IsElliptic`; S → 2.3 `AbcBoundOfDegree` (1.3 `logRadical`, Mathlib `absLogHeight₁`, `discr`); δ → 5.1 `logMinimalDiscriminant` (Tau Ceti `minimalDiscriminantIdeal`); h(j) → Mathlib `absLogHeight₁`, `W.j`; h_∞ → 1.1 `archimedeanHeight`; φ → 5.1 `logTameConductor`, 4.1 `tameExponent`; route → 6.1 ← 5.2–5.3 ← 4.1–4.6, 1.2.
- Downstream use: 10.1(a) (headline 3, `modifiedSzpiro_of_abcBound`), 6 clauses: E/ℚ elliptic → Mathlib; global minimality → Tau Ceti `IsGlobalMinimal`; Q → 2.2 `AbcBound`; N(E) → Tau Ceti `algorithmicConductor`, `Ideal.absNorm`; T(W) ∣ N(W) → 9.2; bound for N divisible by T(W) → 8.3(a) ← 8.1, 8.2, 2.2(c), Tau Ceti `IsGlobalMinimal.dvd_six_of_pow_dvd`.
- Downstream use: 9.2 (headline 4, `tameDivisor_dvd_conductor_and_conductor_dvd_mul`), 5 clauses: E and W₀ with base change E → Mathlib `baseChange`; minimality → Tau Ceti `IsGlobalMinimal`; T(c₄, Δ) → 8.1 `tameDivisor`; lower divisibility → Tau Ceti `IsGlobalMinimal.dvd_absNorm_algorithmicConductor_iff`, `…sq_dvd…`; upper → 9.1 (TameSzpiro §1.2; NeronModelsAndSemistableAbelianVarieties §§5.3b, 5.3e, 5.3g) through `exists_isTateTerminal_reductionSymbol`, `pow_dvd_absNorm_algorithmicConductor_iff`.
- Source locators: the 15 sampled sections checked against 23 AAC26 files at commit 91ea0fd (statements, further/statements, projects 05 and 10); 8.1's first locator is the only miss (C01).
- Library declarations: all 89 backticked library names of the README elaborated with `#check` at the pins without error; each supplier-contract name lies in its stated file; the 13 `Suggested.lean` declarations `#check`ed, types equal the README statements, no binder lost.
- Cross-roadmap citations: 15 resolved (table above); TameSzpiro read at its open head, the others on main; no supplier drift between the merge base and main.
- Automatic checks: all passed; dependency check output `depcheck: 40 roadmaps, 134 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` gives four `sorry` warnings only; the supplier's `Suggested.lean` with the §1.7 declaration elaborates with `sorry` warnings only.
- One-tactic probe: `simp`, `rfl`, `norm_num`, `positivity`, `decide`, `infer_instance` on the four theorems; none closes any.
- Duplication by object: no Tau Ceti or Mathlib declaration of the archimedean height, the radical, the predicates, the tame exponent or conductor, T(x, k), the covolume bound or the area-integral identity; no Faltings height at the pins; no other roadmap's Lean declares these.

Overlap check: read TameSzpiro, TruncatedCountingAndTheAbcConjecture, EllipticCurvePeriodsAndModularParametrizations, EllipticCurves, ArakelovGeometryAndAbelianHeights. Each shared object has one owner, cited here and not restated: the exponent 2 at additive p ≥ 5 (TameSzpiro §1.2); qualitative abc ⇒ modified Szpiro and the minimal pair (EllipticCurves Layer 8); the period lattice and its Faltings formulas (EllipticCurvePeriodsAndModularParametrizations §§1.1, 5.1–5.2); the Faltings height (ArakelovGeometryAndAbelianHeights §3.1). Ownership against the open pull requests was checked for those with readable heads.

Source independence: 18 passages compared with 1 source (AAC26, a Lean development without prose), none shared beyond formulas and formal statements the mathematics forces; largest share AAC26, 35 of 35 locator groups; contents compared with AAC26's layout (statement files, project directories): independent.

Research link: the headline targets are explicit-constant forms of abc ⇒ Szpiro and abc ⇒ modified Szpiro, which EllipticCurves Layer 8 states qualitatively, over number fields of fixed degree and over ℚ; statements and constants are those of AAC26 (statements/SzpiroConjecture.lean, SzpiroConjectureSharp.lean). Rests on the README and AAC26.

Scope: in scope by a maintainers' decision — Decision 1 ("Roadmaps whose headline targets and central notions are carried by … the Alpöge–Anonymous–Claude proofs") meets published mathematics, personal mathematics and importance and fit. AAC26, the alpoge-anon-claude repository at 91ea0fd, states every headline and Q, S, N, rad_F, T(W). Field: number theory. No cited author (Alpöge, Sutherland) matches the pull request's author.

## Not verifiable

- `P5/MD/WeierstrassCurveHeightOneSpectrum.lean` (cited at 4.1, 4.2, 4.5, 5.1, 6.1) was read through a fetched summary of the file at the cited commit, not line by line; its definitions of the local invariants agree with the README.

## Source issues

- none

## For the human reviewers

- Licence: `AbcBound`, `AbcBoundOfDegree`, `logRadical` and `tameDivisor` (`Suggested.lean` lines 61–83, 148) restate AAC26's NaturalInequalityAt, SharpInequalityAt, logarithmicRadical and natAbsPrimeFactors. Statements and binders are the same, the names differ. AAC26 is Apache-2.0 (the LICENSE at the cited commit).
