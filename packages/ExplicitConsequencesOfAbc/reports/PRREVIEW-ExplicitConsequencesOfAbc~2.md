# Review of ExplicitConsequencesOfAbc (pull request #7171 at 7562b7c)
**Verdict:** accepted

**Summary.** Accepted; there are no findings: every theorem, route, Check and constant of the fifteen sampled sections and of the four headlines (6.2, 7.1, 9.2, 10.1) was recomputed and holds, the sampled locators were read in AAC26 at the cited commit, and the four `Suggested.lean` theorems state what their README sections state. The supplier addition, EllipticCurvePeriodsAndModularParametrizations §1.7, is correct, general, and placed and numbered by the rule. There are three small corrections (locators in 8.1 and 7.3 that name files without the cited object, a Conventions sentence that misplaces 3.3, and two sentences of the description) and two format notes, none blocking; the head is the one the previous review read, so that review's corrections stand unrepaired and are restated here. For the humans there is one licence fact.

## C01 — The locators of 8.1, and the first locator of 7.3, name files that do not contain what they are cited for

A reader who opens them to find the divisor T(W), or the slope-1/2 bound, finds neither. In 8.1 (line 698) the locators are "ST/SzpiroConjecture.lean (the divisor T(W)); P10/SzpiroConjecture/LSeriesBounds/SizeRoot.lean". The first file defines the tower, two constants, the local invariants, the conductor through Tate forms, the root B and the statement, and no divisor (AAC26 lines 15–199); the second defines B and only uses T(W). The divisor, the product over the primes of |k| of p or p² according as p divides x, and T(W) as its value at (c₄, Δ), are defined at the top of `P10/MD/WeierstrassCurveHeightOneSpectrum.lean` (the same file stands in P5/MD), which 8.2 already cites. Replace the first locator of 8.1 by that file.

In 7.3 (line 663) the first locator, ST/SzpiroConjectureSharp.lean, holds the area integral and the height built from it over ℤ, and its number-field statement has only the three slope-6 bounds. The slope 1/2 + 1/(m+1) bounds with the constants 2·C(d, 3m + 7) + 15 and 2·(A(d, 3m + 7) + 12) are in the two other files 7.3 cites (P5/AS/SzpiroIndex.lean, P5/SA/CorollariesCondition.lean), and the number-field height in P5/MD/TwoCubic.lean. Either drop the first locator or say what it is cited for ("the area integral and the height over ℤ").

## C02 — The Conventions class every target absent from `Suggested.lean` as a step toward the headlines or a short consequence of them; the reduction of 3.3 is neither

The "Formal statements" bullet (line 36) says the other targets "are steps toward these theorems or short consequences of them". No *Needs:* line and no Dependencies paragraph of Layers 4–10 cites 3.1–3.3, and the one-field statement of 3.3 is a long induction, so a reader is not told why the S ⇒ P reduction, which the same bullet names as Part II's input, is left out of the Lean file. It is statable at the pins: a trial definition of N_f (a finite sum like `logRadical`, over the v with valuation of x above 1 or of f(x) below 1) and of P(C) over `Polynomial ℤ` elaborated against the file's own imports. Either would do:

- state the reduction of 3.3 in `Suggested.lean` with the definitions of 3.1–3.2 it needs; or
- say in that bullet that Layer 3 is a separate branch, used by no later layer and kept in the README for Part II.

## C03 — Two sentences of the description do not describe the head

The summary block reads "slope 6 + 1/(m+1) for the minimal discriminant and h(j) over number fields (`szpiro_of_abcBoundOfDegree`), likewise for the Faltings height". The head's 7.3 has slope 1/2 + 1/(m+1) for the Faltings height, and `Suggested.lean` states no Faltings-height bound (its module docstring says why). The sentence would read "…, and slope 1/2 + 1/(m+1) for the Faltings height (README only, the Faltings height being absent at the pins)".

The paragraph on supplier additions says "new sections at the end of a layer … nothing else in those folders changes". The change adds one section, §1.7 at the end of Layer 1 of EllipticCurvePeriodsAndModularParametrizations, and its one declaration at the end of that roadmap's `Suggested.lean`.

## N01 — `tameExponent` has no Check against its plausible wrong reading on the given equation

A Check in 4.1 would separate the definition from reading Mathlib's predicates off W itself: y² = x³ − 625x over ℤ_(5) is not minimal (the non-example of 4.3), its minimal model y² = x³ − x has good reduction at 5, so f = 0, where the predicates on the given equation would give 2, each of them including minimality.

## N02 — A rounded value in the Checks of 5.3

"H ≈ 19.45" (line 505): h(x) = log 4348377 = 15.2853 and γ̄ = 6·log 2 = 4.1589, so H = 19.444, which rounds to 19.44. The inequality H ≥ n(W) ≈ 18.62 is unaffected.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
| --- | --- | --- | --- |
| 1.1 h = h_fin + h_∞ | 3/2; 1 + i in ℚ(i) | log 2 + log 1.5 = log 3; h_∞(1+i) = ½ log 2, ¼ log 2 without multiplicity | holds; AAC26 JInvHxdef uses Mathlib's place decomposition |
| 1.2(a), (b) | ℚ(√2), m = 6; ℚ(i), m = 2; y = 1/2 | 2 log 2 + log 9 = 2 log 6; 2 log 2 = 2 log 2; 0 = h_fin(2) | holds; HeightOneSpectrumLog proves the case 6 |
| 1.3 rad_F | 1/9; −1 over ℚ, ℚ(i); 2 | log rad 72 = log 6; log 2 and ½ log 2; log 2 = log 2 | holds; Lean sum equals AAC26's (valuation ≠ 1 at x or x − 1) |
| 2.1 C₂ ≤ C₁ | d = 0, 1; n = 0 | M₁ = M₂ = 24^160·4 at (1,0); d = 0: M₂ ≤ M₁² ≤ 2^M₁ | holds; C₁, C₂, C₅, K, A₅ equal the source's |
| 2.2(a)–(c), non-example | 1 + 1 = 2; 12 − 3 = 9; b = 3^(2^n) − 1 | K ≥ 2^(−ε); 4 ≤ K·6^(1+ε) ⇒ 12 ≤ 3K·6^(1+ε); c/rad ≥ 2^(n+1)/3 | holds for all real ε, K |
| 2.3(a)–(e) | ε = −1; d = 1; d = 2, ε = 4; x = −1 | (1+ε)D/d ≤ A·D; D_ℚ = 0; 5/2 > 2; h(−1) = 0 ≤ (1+ε)(log 2 + d_F) + C | holds; S, N equal AAC26's statements |
| 3.1 (a), (b), Checks | X² + 1 at 2; X(X−1) at 1/9; X² at 2^k | log 5; log 6 = rad; (n/(n+1))k log 2 against log 2 + C | holds |
| 3.2 q₁–q₁₅, Φ, Ψ | each formula; (1,1); e = 0 | q₁ = 3, q₂ = 108, q₄ = q₆ = 4; D_pol(0,H,n) = n + 1; s⁺(1,1,0) = (9, q₁₅, 1) | all fifteen and both recursions equal FS/BuchiProblem.lean |
| 3.3 reduction and outline | X³ − 2; division by 1 + δ | G = X(X³−2)/3, degree 4 = 3·1 + 1; b = (1,−1), E = −2; (m − 1 − δ·deg A)h ≤ N_g + B + const | holds; C = C′(d, D_pol) + C_pol as Corollaries12 |
| 4.1(a)–(e) | residue char 3, 2 at m = 1; 11a1 at 2, 11; y² = x³ − x at 2 | char 3: v(Δ) ∈ {0} ∪ [2,∞); char 2: all four terms ≥ 4; (m,α,β) = (0,4,3), (5,0,0), (6,4,∞) | holds; 27·1728 = 6⁶ |
| 4.3 t ≤ s | y² = x³ − 625x at 5; y² = x³ − x at 2 | t = 1 > s = 0, not minimal; t = 1 ≤ s = 1; valuation m + 12s − 12t | holds |
| 4.4 γ + b ≤ α + β + f + 4s | 11a1 at 2, 3, 11; 53a1 at 2; three cases | 7 ≤ 11; 1 ≤ 4; 1 ≤ 1; 1 > 0 without 4s; f = 2 forces t ≥ 2s + 1 | holds; equals AAC26's local statement |
| 4.5, 4.6 | 11a1 at 2, 3, 11; y² = x³ + 5⁵; y² = x³ + 1 | 6 ≤ 6, 12 ≤ 12, 0 ≤ 0; 10 = 10; 3, 4 ≤ 22 | holds |
| 5.1–5.3 | 11a1; y² = x³ − x; y² = x³ + 5⁵ | δ = 5 log 11; 19.61 ≤ 25.68; 22.16 ≤ 55.51; H = 19.444 ≥ 18.62 | holds (N02) |
| 6.1 | 11a1, ε = 1/100; c₄c₆ = 0 | 2.95 ≤ 10.50; ½ log 2 + 4 log 6 = 7.514 < 8; 4.826 ≤ 7.307 | holds; source has 8 for max(δ, h(j) − log 1728), 9 for n(W) |
| 6.2 headline, Lean | m = 0; general m; 11a1 | 6(1+ε)/(1−5ε) = (36m+42)/(6m+6); 6/(1−5ε) ≤ 41/6; 18.62 ≤ 72.79 + 7C | holds; signature equals README |
| 6.3 | D_F = 0; Σ = {11} | 56 ≤ 56(1 + D_F); 18.62 ≤ 33.57 + 7A + 56 | holds |
| 6.4 | C₂(d, 36m+40); A₅(1,40); C₅(1,40) | M₂ = ((d+3)!)^160(36m+42)²; T₂(210000); T₂₀₀(41) | holds; equals the source's sharp constant; computability as in the source |
| 7.1 headline, Lean | y² = x³ − x; 11a1; scaling u | 6.875 ≥ 0.144; 1.8515 ≥ 0.0368; 4R³ + R³/12 + R³/216 ≤ 5R³, 2π/5 ≥ 1 | holds |
| 7.2 | 11a1; j = 1728 | −3.70 ≤ 18.62 + 7.455; 1728 ≤ 1729·1728 | holds |
| 7.3 (C01) | m = 0, 1; constants | slope 3/2; (12/11)/(12/11) = 1; (3m+8)/(6m+6) ≤ 4/3; 12 + 0.621 < 13 | holds; first locator lacks the statement |
| 8.1 (C01) | T(496, −1728·11⁵); T(48, 64); T(0, 12) | 132; 4; 36, each also from `tameDivisor` by kernel evaluation | holds; locators wrong |
| 8.2 | (496, 20008); (3, 0); (80, 704) | 4·327490944 = 1309963776; 27 ≤ 9⁵; 450560 ∤ 225280 | holds; (b) equals the source's statement |
| 8.3 | y² = x³ − x; (b) at general m | u = 2, 4096·27 = 110592 = 48³ = 1728·64; exponent 6 + 1/(m+1), constant 6¹²·36⁷·K⁷ | holds |
| 9.1 | y² = x³ − 2x at 2; y² = x³ + 5⁵ at 5; p = 2, 3 by Ogg | 3 ≤ 9 ≤ 9; 10 ≤ 10 ≤ 10; f ≤ 8, 5 gives m + 7, m + 4 | holds; statement equals the source's over ℤ_p |
| 9.2 headline, Lean | 11a1; y² = x³ − x; y² = x³ − 2x | 11 = 11; 4 ∣ 32 ∣ 6912; f₂ = 8 = 2 + 6 | holds |
| 10.1(a) headline, Lean | n = 0; y² = x³ − x | 6(n+7)/(n+1) = 6 + 36/(n+1); K₅³⁶(36N)⁴²; 110592 ≤ B(ε,K,32)¹² | holds; equals the source's statement with its conductor |
| 10.2 | 11a1; y² = x³ − x; II* at 5 | 5 ≤ 5, tam 5 ≤ 6; 2 ≤ 6, 2 ≤ 7; 1 ≤ 10 | holds |
| 10.3 | k = 1; k = 2, n = 720; local factors | d(n) ≤ 4n; 30 ≤ 256·26.83; a + 1 ≤ 2k·p^(a/k) for p ≤ 2^k, ≤ p^(a/k) above | holds; hypotheses of the cited §3.1c met with D = 2k, B = 2^k |
| 10.4 | k = 12; k = 1 semistable | 24^4096·B; 4·B¹² | holds; equals the source's statement |
| Scope bullets | k = 1, 2 of the divisor bound; U(τ) | 3.003 against 4, 4803 against 256; U ≥ (2π)⁻¹²/1729 | hold |
| 3.3 (C02) | *Needs:* lines of Layers 4–10; trial statement of P(C) | no citation of 3.1–3.3; N_f and P(C) elaborate at the pins | Conventions sentence inaccurate |
| §1.7 addition | y² = x³ − x; 11a1; scaling u; cubic without 4 | 6.8752; F_W = 4z³ − 4z² − 40z − 79, disc 16Δ; \|u\|⁶·\|u\|⁻⁴ = \|u\|²; factor 4 | holds |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 1.1 | DiophantineApproximationAndTranscendence §0.2 | main | yes | as H_K(x)^[L:K] = H_L(x); the pinned `absLogHeight₁_map` is cited beside it |
| 4.1 | EllipticCurves §4.1 | main | yes | Mathlib's predicates on `W.minimal R` |
| 4.1(c), 5.1(b), 9.1, 9.2, 10.2 | EllipticCurves §4.4 | main | yes | symbols, component counts, exponent v(Δ) − m + 1; the pinned declarations need only a perfect residue field |
| 10.2 | EllipticCurves §4.2 | main | yes | E₀ and the index |
| 5.1, 8.3 | EllipticCurves Layers 4.5a, 4.5b | main | yes | minimal discriminant ideal, global minimality, u = ±1 over ℤ |
| 8.2, 8.3, 9.2 | EllipticCurves Layer 8 | main | yes | minimal pair, algorithmic conductor, qualitative implication |
| 7.1 | EllipticCurvePeriodsAndModularParametrizations §1.1 | main | yes | g₂ = c₄/12, g₃ = c₆/216 |
| 7.1, 10.1 | EllipticCurvePeriodsAndModularParametrizations §1.7 | this change's addition | yes | covol = 2∫\|F_W\|⁻¹, integrable |
| 10.1 | EllipticCurvePeriodsAndModularParametrizations §§2.6, 5.1 | main | yes | Néron lattice of a globally minimal equation; h = −½ log covol |
| Conventions, 7.2 | EllipticCurvePeriodsAndModularParametrizations §5.2 | main | yes | lattice expression for every W, invariant under changes of variables |
| Conventions, 7.2 | ArakelovGeometryAndAbelianHeights §3.1 | main | yes | Faltings height |
| Scope | ArakelovGeometryAndAbelianHeights §5.9 | main | yes | h_st ≤ h(j)/12 + 3 and the function U |
| 9.1, 9.2 | TameSzpiro §1.2 | open, at its head | yes | exponent exactly 2 when 2, 3 are units, R not complete, perfect residue field |
| Scope | TameSzpiro §§2.2, 3.1 | open, at its head | yes | signed triple and weighted bound; I₀* exponent 6 |
| 9.1 | NeronModelsAndSemistableAbelianVarieties §§5.3b, 5.3e, 5.3g | main | yes | m = component count of the symbol; Ogg's formula; f ≤ 8 over ℚ₂, ≤ 5 over ℚ₃ |
| 10.3 | AnalyticNumberTheoryPartI §3.1c | main | yes | τ(n) ≤ D^B n^ε from local factors, D ≥ 1 |
| Scope | AnalyticNumberTheoryPartI §3.1 | main | yes | constant max(1, (ε log 2)⁻¹)^B |
| Scope | TruncatedCountingAndTheAbcConjecture §§2.1, 2.3 | open, at its head | yes | Form-abc inequality over ℚ, Langevin's theorem |
| §1.7 (addition) | its own §§1.1, 1.3 | main | yes | pinned lattice; scaling law for the fourth Check |

- Downstream use: 6.2 (first headline of the Summary; `szpiro_of_abcBoundOfDegree`), 8 clauses: F of degree d → Mathlib `NumberField`, `Module.finrank`; W elliptic → Mathlib `IsElliptic`; S → 2.3 `AbcBoundOfDegree` (1.3 `logRadical`, Mathlib `absLogHeight₁`, `discr`); δ → 5.1 `logMinimalDiscriminant` (Tau Ceti `minimalDiscriminantIdeal`); h(j) → Mathlib `absLogHeight₁`, `W.j`; h_∞ → 1.1 `archimedeanHeight`; φ → 5.1 `logTameConductor`, 4.1 `tameExponent`; route → 6.1 ← 5.2, 5.3 ← 4.1–4.6, 1.2.
- Downstream use: 10.1(a) (third headline; the explicit form of EllipticCurves Layer 8's implication; `modifiedSzpiro_of_abcBound`), 6 clauses: E/ℚ elliptic → Mathlib; global minimality → Tau Ceti `IsGlobalMinimal`; Q → 2.2 `AbcBound`; N(E) → Tau Ceti `algorithmicConductor`, `Ideal.absNorm`; T(W) ∣ N(W) → 9.2; bound for N divisible by T(W) → 8.3(a) ← 8.1, 8.2, 2.2(c), Tau Ceti `IsGlobalMinimal.dvd_six_of_pow_dvd` (hypotheses u⁴ ∣ 27c₄, u⁶ ∣ 54c₆, implied by those of 8.3).
- Downstream use: 9.2 (fourth headline; the primes 2 and 3 added to TameSzpiro §1.2; `tameDivisor_dvd_conductor_and_conductor_dvd_mul`), 5 clauses: E with integral W₀ → Mathlib `baseChange`; minimality → Tau Ceti `IsGlobalMinimal`; T(c₄, Δ) → 8.1 `tameDivisor`; lower divisibility → Tau Ceti `IsGlobalMinimal.dvd_absNorm_algorithmicConductor_iff`, `…sq_dvd…`; upper → 9.1 (TameSzpiro §1.2; NeronModelsAndSemistableAbelianVarieties §§5.3b, 5.3e, 5.3g) through `exists_isTateTerminal_reductionSymbol`, `pow_dvd_absNorm_algorithmicConductor_iff`.
- Source locators: the 15 sampled sections read against 27 files of AAC26 at commit 91ea0fd (five statement files, 21 project files, the licence); two misses, both in C01.
- Library declarations: the 91 names of the supplier contracts each found in its stated file at the pins; 14 opened for their hypotheses (Tau Ceti `Reduction/Curve.lean`, `Reduction/Conductor.lean`, `MinimalModel/DiscriminantIdeal.lean`, `Period/Lattice.lean`, `NumberTheory/AbcConjecture.lean`; Mathlib `EllipticCurve/Reduction.lean`).
- Cross-roadmap citations: 19 rows resolved (table above), TameSzpiro and TruncatedCountingAndTheAbcConjecture at their open heads, the others on main; ExplicitConsequencesOfAbcPartII is a package on the board.
- Automatic checks: all passed; the dependency check prints `depcheck: 40 roadmaps, 134 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` gives four `sorry` warnings and nothing else; the supplier's `Suggested.lean` with the §1.7 declaration gives `sorry` warnings only; `#check @name` on the declarations shows the README's statements, no binder lost.
- One-tactic probe: `simp`, `rfl`, `norm_num`, `infer_instance`, `positivity`, `decide` on the four theorems; none closes any.
- Duplication by object: no declaration of the archimedean height, the radical, the predicates, the tame exponent or conductor, T(x, k), the covolume bound or the area-integral identity in the pinned Mathlib or Tau Ceti (the period directory has scaling and conjugation laws for the covolume only), and none in a roadmap on main; no Faltings height at the pins.
- Previous review: it had no findings; its three small corrections and its format note are unrepaired at this head, which is the head it read (C01–C03, N01 above).

Overlap check: read TameSzpiro, TruncatedCountingAndTheAbcConjecture, EllipticCurvePeriodsAndModularParametrizations, EllipticCurves, ArakelovGeometryAndAbelianHeights. Each shared object has one owner, cited here and not restated: the exponent 2 at additive primes where 2 and 3 are units (TameSzpiro §1.2); the Form-abc inequality over ℚ (TruncatedCountingAndTheAbcConjecture §2.1); the period lattice and the lattice formulas for the Faltings height (EllipticCurvePeriodsAndModularParametrizations §§1.1, 5.1, 5.2); the qualitative implications and the minimal pair (EllipticCurves Layer 8); the Faltings height and h_st ≤ h(j)/12 + 3 (ArakelovGeometryAndAbelianHeights §§3.1, 5.9). Ownership against the open pull requests was checked by search over their heads.

Source independence: 12 passages compared with 1 source (AAC26, a Lean development whose cited files carry no prose beyond one header comment), none shared beyond formulas and formal statements the mathematics forces; largest share AAC26, 34 of 34 locator lines; contents compared with AAC26's layout (statement files, project directories by import structure): independent.

Research link: the headline targets are explicit-constant forms of abc ⇒ Szpiro over number fields of fixed degree and abc ⇒ modified Szpiro over ℚ, with conductor and Faltings-height bounds; statements and constants are those of AAC26 (Alpöge; Sutherland, 2026), statements/SzpiroConjecture.lean and SzpiroConjectureSharp.lean; EllipticCurves Layer 8 has the qualitative forms. Rests on the README and AAC26.

Scope: in scope by a maintainers' decision — Decision 1 ("Roadmaps whose headline targets and central notions are carried by … the Alpöge–Anonymous–Claude proofs") meets published mathematics, personal mathematics and importance and fit: AAC26 (GitHub, commit 91ea0fd, read there) states every headline and Q, S, N, rad_F, T(W); the constants 7C + 56 and the true Faltings height are derived here from its statements. Field: number theory. No cited author matches the pull request's author.

## Not verifiable

- None of the sampled locators. The AAC26 files cited only by sections outside the sample (2.1's tower files, 3.1, 8.3, 9.2's counting files, 10.1's four files) were not opened this round.

## Source issues

- none

## For the human reviewers

- Licence: `AbcBound`, `AbcBoundOfDegree`, `logRadical`, `tameDivisor` and the statements of 6.2 and 10.1(a) in `Suggested.lean` follow AAC26's statement files in shape and binders under other names; the formulas of 3.2 are its constants. AAC26 is Apache-2.0 (its LICENSE at the cited commit).
