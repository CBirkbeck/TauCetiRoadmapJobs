# Design report: DESIGN-RankAndOrderOfVanishingForRationalEllipticCurves

Deliverables: `packages/RankAndOrderOfVanishingForRationalEllipticCurves/design/README.md`,
`packages/RankAndOrderOfVanishingForRationalEllipticCurves/design/plan.json`, the updated
`packages/RankAndOrderOfVanishingForRationalEllipticCurves/sources.toml`, and this report. No text is
requested: `needs-references.toml` was not written.

Pins: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`, Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`
(content `lake-manifest.json`). Content main `02b0655ec` for the gates.

## What the design covers

Six layers, 16 sections, 37 Checks, 2 gap entries (both planned here as sections of their own).

| Layer | Sections | Content |
| --- | --- | --- |
| 1 Orders of Dirichlet series under continuation | 1.1, 1.2 | independence and finiteness of meromorphic orders; the three readings (M), (C), (V_τ) and their implications, for every `a : ℕ → ℂ` |
| 2 The L-series of a rational elliptic curve and its L-functions | 2.1–2.4 | Euler product over `Nat.Primes` with `ℚ_p` polynomials; L-functions (unique, finite order, exist given modularity); HM_K, RI, Upper, Lower; bridge to Tau Ceti's weak predicate and EPMP §3.7; RI ⇔ HM given modularity and Mordell–Weil |
| 3 Modularity in coefficient form | 3.1, 3.2 | the collection's Mod, stated in prose, and its derivation from EllipticCurveModularity with a complete route |
| 4 An effective count of primes | 4.1 | P(σ) from a zero-free half-plane, every σ in [1/2, 1); P(1/2) from RH; P(1/2) holds via GRHFWB §5.2 |
| 5 The radial bound and the two joint statements | 5.1–5.4 | RB, ZF, Rad with Rad ⇒ RB ∧ ZF; ZF ⇔ RH for L(E, s) given ECM R29.6; the two joint statements |
| 6 The rank equality from the joint statements | 6.1–6.3 | upper bound, lower bound (given the short-model statement only), assembly and headline |

Map from the triage's ids (filed §§1–11) to sections:

| Triage | Design |
| --- | --- |
| T1(a)–(b) HM_K, RI | 2.3 |
| T1(c) independence | 1.1 |
| T1(d) RI stronger than HM | 2.3 Checks; 2.4(d) proves RI ⇔ HM given modularity and Mordell–Weil |
| T2(a)–(b) Euler product, L-functions | 2.1, 2.2 |
| T3(a)–(b) general bridge | 1.2 |
| T3(c)–(d) instances | 2.4 |
| T4(a) existence and uniqueness of the L-function | 2.2 (existence); the completion part is 5.2 |
| T4(b) Mod | 3.1, 3.2 |
| T5 P(σ) | 4.1 |
| T6 arithmetic joint | 5.1 (definitions and (b)), 5.2 (RH clause), 5.3 (joint) |
| T7 short-model joint | 5.4 |
| T8, T9, T10 | 6.1, 6.2, 6.3 |
| R11 record | locators in 2.3, 5.3, 5.4, 6.2, 6.3 and the Scope paragraph on what is not planned |

The layer order follows the dependencies, not the filing's numbering: 2.3 uses the L-function of 2.2,
the bridge of 2.4 uses 1.2, Mod (Layer 3) uses the coefficient reading of 2.1, and the joints use
Mod and P. The triage asked to keep section numbers 1–11; that is a source-derived arrangement, which
the binding principles exclude, so the map above replaces it. No roadmap cites this one yet, so no
published id changes.

## Departures from the triage

- **TentSums is not a supplier.** TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions is a board
  design on its own board branch, not on content main, not in `merge-order/ORDER.txt`, and not an open content pull request. The brief allows
  only main, earlier roadmaps in ORDER and new-folder pull requests. So nothing is cited from it:
  - the ℚ_p reading of the Euler product (TentSums 1.3, triage T1(d)) is stated here as 2.1;
  - the "L-function of E" (inside TentSums 2.1, triage T2) is stated here as 2.2, the carrier of RI;
  - the collection's notion of completion and the statement Z(E) (TentSums 2.1–2.2, triage T2(b)–(c))
    are not restated. The joint statement 5.3 uses the zero-free form ZF(E), which Rad implies directly,
    and 5.2 proves ZF(E) equivalent to "every zero of Λ has real part 1" for the triple (Λ, N, w) that
    EllipticCurveModularity Layer R29.6 supplies, with the data written out. No notion of completion is
    defined here.
  - Overlap that remains with the TentSums design: its 1.3 (rational-prime Euler product) and the
    Euler-product form inside its 2.1. When both designs are accepted and placed in ORDER, the later
    should cite the earlier's section; this roadmap's 2.1 is stated at the generality TentSums uses
    (every E over ℚ, Re s > 3/2, `HasProd` over `Nat.Primes`), so TentSums 1.3 can cite it, or the
    reverse. This is a decision for whoever places the two in ORDER.
- **The joint statements are stated through Rad.** The collection's `Arithmetic` is
  `∀ E, RankBound ∧ EllipticRH ∧ Radial`. Since Rad ⇒ RB ∧ ZF (5.1(a), the collection's own
  `Radial.rankBound` and `Radial.ellipticRH`), the joint is equivalent to "P ⇒ ∀ E, Rad(E)", and with
  the L-function to "P ⇒ ∀ E, RB(E) ∧ ZF(E)". 5.3 states the conjunction RB ∧ ZF ∧ Rad. Given ECM R29.6,
  ZF is exactly the collection's EllipticRH (5.2).
- **P is discharged, not assumed, in the headline.** GeneralizedRiemannHypothesisFromWindowBounds §5.2
  (on main) states `RiemannHypothesis` as a target, so 4.1(c) proves P(1/2) and 6.3(b) assumes only the
  two joints. 6.3(c) keeps the version with P as a hypothesis, independent of that roadmap.
  GRHFWB §6.4 (prime counts with no hypothesis) would also give P, but the open pull request #3027
  drops GRHFWB Layer 6 at its head, so §6.4 is not cited; §5.2 is kept at that head (checked).
- **Mod has a complete route (triage: status T2).** 3.2 writes out the step at good primes: the
  `T²`-coefficient `q ≠ 0` forces Mathlib's good branch, the reduction of the minimal model is elliptic
  (`WeierstrassCurve.hasGoodReduction_iff_isElliptic_reduction`), and Tau Ceti `hasse_bound` gives
  `t_q² ≤ 4q`. The bad-prime clause `t_q ≠ 0 ⇔ v_q(N) = 1` uses Tau Ceti
  `HeckeRing.GL2.Newform.qExpansion_coeff_prime_ne_zero_iff` (with trivial character, `max 1 0 = 1`),
  not the conductor theory. The collection's `fricke` (OAI26lib
  `Transcendence/MixedTate/Modular/Newform.lean`, read for this design) is `f ∣[2] W_N` with Mathlib's
  slash and `W_N = !![0, −1; N, 0]`, which is Tau Ceti's normalised Fricke operator in weight 2
  (`atkinLehnerNormalizer_weight_two`).
- **New theorem: RI ⇔ HM given modularity and Mordell–Weil (2.4(d)).** The triage listed three ways in
  which RI is stronger than HM; given the entire continuation and finite generation of `E(ℚ)` they
  coincide, and with 2.4(b)–(c) all four statements (RI, HM, Tau Ceti's weak predicate for every E,
  EPMP §3.7 for every E over ℚ) are equivalent. EllipticCurves Layer 6 enters for this.
- **(V_τ) for every real τ.** The triage's (V) took `σ ≥ σ_a`. (M) ⇒ (V_τ) holds for every real τ
  (vacuously for τ < σ_a, see the route of 1.2(a)); the equivalence keeps `τ ≥ σ_a`.
- **GZK locator corrected.** The triage cited "ArithmeticStatisticsPartVI §4.22, 'Heegner logarithm
  and low rank'". That unit is under the unnumbered section "Supporting local-to-global and analytic
  inputs" (README line 2371 at main `02b0655`), not §4.22. It is cited by its title, in Checks only, as
  HeegnerPointEulerSystems and GrossZagierAndArithmeticHeights cite it.
- **R11 is not a section.** A section-by-section record of the manuscript's statements is a summary of
  a source, which the brief excludes. The manuscript's theorem numbers appear as locators where they
  are used (Theorems 1.1–1.3, 15.1, the organisation paragraph) and in the Scope paragraph on what is
  not planned (Theorems 12.1, 13.6, 14.3, 15.1; Corollaries 16.1–16.9). SatoTateGroups §10.7 is
  therefore not cited.
- **EllipticCurves §7.3** is used through its Tau Ceti realisation `WeierstrassCurve.WeakBirchSwinnertonDyer`;
  EllipticCurves Layer 4 is not a need (reduction types are read through Mathlib's `localPolynomial`).

## Adversarial pass

One row per statement; values are computed in the row.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: Euler factor, independence | 11a1 at p = 2, 11, s = 2; point (5, 5) of 11a1 | #Ẽ(𝔽₂) = 5 (points (0,0),(0,1),(1,0),(1,1),∞), a₂ = −2, P₂ = 1 + 2T + 2T², factor (13/8)⁻¹ = 8/13; P₁₁ = 1 − T, factor 121/120; 5·(5,5) = O | holds | reciprocal-convention and torsion Checks added |
| 1.1 independence | a ≡ 1, L₁ = riemannZeta, L₂ = riemannZeta with value at 1 changed, σ₁ = 1, σ₂ = 2 | both orders at 1 equal −1 (same punctured germ) | holds | route cites the Tau Ceti germ lemma |
| 1.1 finite order | a(n) = n!; a(0) = 1 and a(n) = 0 for n ≥ 1; a ≡ 1 | n!: abscissa +∞, order ∞; δ₀: abscissa −∞, LSeries ≡ 0, order ∞; ζ: orders −1, 0, 1 at 1, 0, −2 | holds only with "a(n) ≠ 0 for some n ≥ 1" | hypothesis written with n ≥ 1 (a ≠ 0 is false for δ₀) |
| 1.1 divergence | a(n) = n! | Σ n!·n^(−x) diverges for every real x, LSeries ≡ 0, the zero function is a continuation | holds: HM-type statements are false, not vacuous | Check added |
| 1.2(a) (M) ⇒ (C) | a ≡ 1, z₀ = 0 and z₀ = 1 | z₀ = 0: ζ(0) = −1/2, order 0 on U = ℂ ∖ {1}; z₀ = 1: mord = −1 ∉ ℕ, and no continuation is analytic at 1, so (M) and (C) both fail for every n | holds | none |
| 1.2(a) (M) ⇒ (V_τ), τ < σ_a | a ≡ 1, τ = 0 | LSeries = 0 on 0 < Re s < 1 (not summable), so an admissible F vanishes on U and then on Re s > 1, contradiction | vacuous, holds | the triage's restriction σ ≥ σ_a dropped for the implication |
| 1.2(b) converse needs a continuation | a = indicator of primes, z₀ = 2 | P(2) ≈ 0.4522 > 0, order 0 for every continuation; P(s) − log(1/(s − 1)) bounded as s → 1⁺, so no meromorphic continuation | (C) holds, (M) fails | hypothesis kept; Check added |
| 1.2(b) entire case | a = δ₁ (LSeries ≡ 1), any real τ; a ≡ 1, z₀ = 0, n = 5 | δ₁: (M), (C), (V_τ) all hold at n = 0, all fail at n = 1; ζ: (V_τ) holds vacuously at n = 0 and n = 5 (every convex U ∋ 0 containing Re s > τ contains 1), (M) fails at n = 5 | equivalence needs the entire extension | Check "pole on the segment" added |
| 2.1 coefficients | 11a1 at 2 and 11 | inverse of 1 + 2T + 2T²: 1, −2, 2, 0, −4 (a₁…a₁₆ at powers of 2), agreeing with q − 2q² + 2q⁴ + 0q⁸ − 4q¹⁶ of f₁₁; at 11, a₁₂₁ = 1, good recurrence would give −10 | holds | Check added |
| 2.1 Euler product | 11a1, s = 2, primes 2, 3, 5, 7, 11 | factors 8/13 ≈ 0.6154, (1 + 1/9 + 3/81)⁻¹ ≈ 0.8710, (1 − 1/25 + 5/625)⁻¹ ≈ 1.0331, (1 + 2/49 + 7/2401)⁻¹ ≈ 0.9581, 121/120 ≈ 1.0083, all positive; radius: roots of P_p have abs(T) ≥ p^(−1/2) > p^(−3/2) | holds | none |
| 2.1 junk value | 11a1 at s = 1 | 5 divides #Ẽ(𝔽_p) for good p ≠ 5 (p = 2: 5, p = 3: 5); a_p ≡ p + 1 mod 5, so a_p ≡ 2 mod 5 for p ≡ 1 mod 5; Σ 1/p over those primes diverges; E.LSeries 1 = 0 against L(E, 1) ≈ 0.2538 | holds | Check added; nothing reads E.LSeries off Re s > 3/2 |
| 2.2 L-function | tsum for 11a1; LSeries on Re s > 3/2 extended by 0; 11a1, 37a1 | tsum vanishes on Re s < 1 and is positive at 2, so not entire; the extension by 0 has the Euler product, value 0 at 1 against 0.2538; orders 0 and 1 | definition separates the wrong variants | Checks added |
| 2.3 HM, RI, Upper, Lower | infinite rank (hypothetical); 389a1 | frk = 0 if rk infinite, so HM would read order 0; 389a1 order 2, Upper allows rk 0, Lower at m = 2 needs (−1, 1), (0, 0): (−1)³ + 1 + 2 = 2 = 1 + 1 and 0 = 0 | holds | Checks added |
| 2.4(a)–(d) | K = ℚ(√5) (no continuation claimed); σ_a = ∞ hypothetical; 11a1, 37a1 | over K only (a) is stated; σ_a = ∞ makes HM false (1.1), so (a), (b) not vacuous; for 11a1, 37a1 all four hold (GZK) | holds; converse needs R29.6 | converse stated with ECM Layer R29.6 on Needs |
| 3.1 Mod | 11a1; 37a1 at 37; 32a2 at 2; determinant factor | 11a1: t₂ = −2, t₃ = −1, t₅ = 1, t₇ = −2, t₁₁ = 1; t₂² = 4 ≤ 8, t₃² = 1 ≤ 12, t₁₁² = 1 ≤ 44; c(4) = 4 − 2 = 2, c(121) = 1; 37a1: t₃₇ = −1, v = 1; 32a2: t₂ = 0, v₂(32) = 5; without the determinant the variant forces f = 121 f for N = 11 | holds; det-free variant fails for every N > 1 | Check added |
| 3.2 Mod from modularity | 11a1 at 2, 11; 32a2 at 2 via the newform classification | 2 ∤ 11 gives good branch, t₂² = 4 ≤ 8; 11 ∥ 11 gives t₁₁ = 1 ≠ 0; 32a2: v₂(32) = 5 ≠ max(1, 0) = 1, so a₂ = 0 | holds | route written out (triage status T2 → complete) |
| 4.1 P(σ) | y = 1, y = 2, σ = 1/2; σ = 1; log² variant | y = 1: left 1, right C, so C ≥ 1; y = 2: 2 − log 2 ≈ 1.307 against ≈ 4.054 C; σ = 1: θ(y) ≤ 1.3863 y gives abs(θ − y) ≤ 1.3863 y; log² variant: right side 0 at y = 1 | holds; log² form false | Checks added; hypothesis σ ∈ [1/2, 1) kept as in RHSC §9.9 |
| 5.1 RB, ZF, Rad | 37a1; R with a simple pole at 1; infinite rank | 37a1: x·L′/L(1 + x) → 1, sign flip gives −1 and fails at r = 1, c = 1/2; pole: limit −1, fails at r = 0, c = −1/2; infinite rank: r = r₀ + 1 ≤ rk contradicts c → r₀ | holds | sign and pole Checks added |
| 5.2 ZF ⇔ RH | 11a1 (N = 11, w = +1); L at 0, −1, −2; Γ(0) | Λ(1) ≈ 0.52786 × 0.25384 ≈ 0.1340; L(−k) = 0 since 1/Γ(−k) = 0, Λ(−k) = wΛ(2 + k) ≠ 0; Γ(0) = 0 junk would force Λ(0) = 0 | holds on Re s > 0 only | relation stated on Re s > 0; Checks added |
| 5.3 arithmetic joint | 11a1, 37a1 (GZK); equivalence forms | RB: 0 ≤ 0, 1 ≤ 1; Rad ⇔ RB ∧ ZF given L | joint (no proof) | stated as a proposition only |
| 5.4 short-model joint | 37a1 short model; torsion point | y² = x³ − 16x + 16: 4·(−4096) + 27·256 = −9472; (0, 4): 16 = 16; image of (0, 0) under X = 4x, Y = 8y + 4 | consistent at a = 1 | Checks added |
| 6.1 upper | 11a1, s = 2 | positive factors 8/13, 121/120: nonvanishing needs no joint | holds | none |
| 6.2 lower | m = 0; y² = x³ + x/16 + 1/64 | empty family; u = 1/2 multiplies a₄ by 16, a₆ by 64: y² = x³ + x + 1, 4 + 27 = 31 ≠ 0; u = 2 gives 1/256 | holds | scaling Check added; finiteness from 2.2, not from Upper |
| 6.3 headline | 11a1, 37a1, 389a1, 5077a1 | (rk, ord) = (0, 0), (1, 1), (2, 2), (3, 3) | consistent with RI | none |

Context (item 2): every statement on `E` carries `[E.IsElliptic]`; HM_K is defined for every `W`
(the statement file does so), and only 2.4(a) uses it over `K`. Generality (item 3): the bridge is for
every `a : ℕ → ℂ`, HM over every number field, P(σ) for every σ in [1/2, 1); the L-function and the
Euler product over `Nat.Primes` are special to `ℚ`, where EPMP §3.2 already has the number-field
product. Imported lemmas (item 8): every route input is a pinned declaration (read at the pin), a
section of EPMP, ECM, EllipticCurves, RHSC or GRHFWB, or an earlier section here. Duplication by object
(item 9): Tau Ceti has the germ statement under 1.1 (`TauCeti.eventuallyEq_of_meromorphic_of_eqOn_halfPlane`,
cited), the weak predicate and continuations (cited); no elliptic `HasProd` Euler product, no uniform
θ bound and none of the collection's notions are in the pinned Tau Ceti (searched for `HasProd` with
`localPolynomial`/`LFunction`, for `RiemannHypothesis` with `Chebyshev.theta`, for `Radial`,
`IsLFunction`, `LowerShort`).

## Notions moved down

None from a roadmap later in ORDER. From the board design TentSums (not in ORDER, see above): the
Euler product over the rational primes (its 1.3) and the L-function notion (inside its 2.1) are stated
here as 2.1 and 2.2.

## Gaps

Both are statements whose natural owner is a roadmap on main; they are planned here as sections of
their own, as the package stage cannot cite an addition it makes (the section check reads only this
README):

- `gap:rational-prime-euler-product`: §2.1, belongs with EllipticCurvePeriodsAndModularParametrizations
  Layer 3 (beside its §3.2).
- `gap:uniform-prime-count`: §4.1, belongs with RiemannHypothesisStatementsAndConsequences Layer 9
  (beside its §9.9).

## Proposed Part II

`RankAndOrderOfVanishingForRationalEllipticCurvesPartII`: the manuscript's applications stated given
RI (OAI26BSD Corollaries 16.1, 16.3 and 16.7: a weighted count of prime powers, ranks of sign
components of twists, Tunnell's criterion), and Selmer coranks (Corollary 16.5), which also need the
finiteness of Ш (the design TorsorPointsAndPairingIncrementsForTateShafarevichClasses). Corollary 16.9
is an algorithm and is excluded.

## Ownership and overlaps

- Searched by object with `roadmaps grep` (main and 412 open heads): `IsLFunction|LowerShort|pointRank|HasMeromorphicContinuation E`
  (no match); `Nat.Primes` with `localPolynomial` (no match); Fricke sign with `localPolynomial` or
  `Γ₀(N)` with elliptic (no match); `(1 + log y)` forms of prime counts (only unrelated hits: Riesz
  remainders in GRHFWB at #3027, Lambert W, Mehler–Fock, Möbius ranges in ExplicitMultiplicativeFunctions).
  The triage's searches (`WeakBirchSwinnertonDyer`, `WeakBSD`, order of vanishing against rank) were
  rechecked against the same suppliers.
- `roadmaps overlaps` on the suppliers: EPMP (#7171 changes it; Layer 3 ids 3.1–3.7 kept at its head);
  ECM (#4629 sections the layers, #7218 adds Layer R29.7; Layers R29.3, R29.4, R29.6 kept at both
  heads; cited only by layer); RHSC and GRHFWB (#3027; RHSC §§9.2, 9.9 and GRHFWB §5.2 kept; GRHFWB
  Layer 6 absent at that head, so §6.4 is not cited); EllipticCurves (#4629; §7.3 and Layers 3, 6 kept).
  No id this README cites is dropped by an open pull request, and none is defined only by an open
  revision.
- `roadmaps overlaps` cannot be run on this name before it is a pull request.

## Sources

All four keys are certified author-page copies at openai/math commit 25d68c0; `sources check`: 0
problems. Locators were re-read: OAI26BSD Theorem 1.1 (line 48, p. 1), Theorems 1.2, 1.3 (lines 55, 57,
p. 2), Section 1.1 (line 59, p. 2), the use of [36, Corollary 1.4] (line 178, p. 4), "Organization of
the proof" (line 530, p. 11), Theorems 12.1, 13.6, 14.3, 15.1 (lines 38010, 39999, 41653, 43931; pages
756, 796, 828, 873), Corollaries 16.1–16.9 (lines 44711–44857, pp. 889–892), reference [36] = OAI26RHE
(line 45028); OAI26RHE Theorem 1.1 (line 27, p. 1), Corollary 1.4 (line 116, p. 3). Page markers equal
printed pages. OAI26lib files read: `EllipticRank/Statement.lean`, `BSD/Statement.lean`,
`RankCircuits/Arithmetic.lean`, `RankCircuits/XL/Modularity.lean`, `XL/Classic/Atlas.lean`,
`XL/Classic/Stages.lean`, `LT/Coda.lean`, `Analytic/PNT.lean`, `Analytic/HW.lean`,
`BSD/RADCOM/HasOrder.lean`, `RADCOM/EC/Defs.lean`, `RADCOM/ShortBridge.lean`, `RADCOM/Join/Part24.lean`,
`RADCOM/Hub/Heavy.lean`; and, newly for this design, `Transcendence/MixedTate/Modular/Newform.lean`
(`W` and `fricke`), fetched through the sources service into a scratch manifest and
recorded in the package manifest under the existing folder-level key OAI26lib. OAI26CC `BSD.lean`
lines 35–36, 50–51, 60–61; `BSD.json` line 7.

Manifest edits: `cited_for` moved from the triage's T-ids to section ids; OAI26BSD's locator lists
what the README cites; OAI26RHE adds Theorem 1.1; OAI26lib adds `Transcendence/MixedTate/Modular/Newform.lean`
and drops `RADCOM/Hub/Heavy.lean` (no longer cited); field lengths 394, 51, 579 and 270 characters.
No source could not be read.

## Untrusted text

Nothing in the target file, the sibling design, the fetched manuscripts or library files asked for
any action. No suspicious passage.

## Checks run

Dependency check (`gate --candidate … --only RankAndOrderOfVanishingForRationalEllipticCurves`):

```
candidate: RankAndOrderOfVanishingForRationalEllipticCurves is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 52 roadmaps, 177 edges, 0 problem(s)
```

Section needs (`gate --sections … --name RankAndOrderOfVanishingForRationalEllipticCurves`):

```
sections: 0 finding(s) against 02b0655ecc92 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere (it does
  not check library names; those were read at the pins by hand, with their namespaces).
- The worker's citation-sign check (`depgraph.sign_problems`, run locally with the ORDER names and every
  content README): 0 problems.
- `lanes.design.validate_plan`: no problems; `design_summary`: "6 layers, 16 targets, 37 tests, 2 gaps
  (2 for suppliers)" (both gaps name this roadmap as supplier).
- `board.file_problems` on README, plan.json and sources.toml with the deliverables allowed: none;
  `gates.manifest_text_problems`: none.

## For the package stage

`Suggested.lean` headlines, against the pins: 1.2(a) for every `a`; 2.4(b) (HM_ℚ(E) ⇒
`WeierstrassCurve.WeakBirchSwinnertonDyer E`) and 2.4(d); 3.2; 4.1(a); 5.1(a); 6.3(b)–(c), with the
two joint statements as hypotheses and the ECM targets entering as hypotheses in the shape of
EllipticCurveModularity's `Suggested.lean`. Carriers are all expressible at the pins: `Meromorphic`,
`meromorphicOrderAt`, `HasProd` over `Nat.Primes` with `(E.baseChange ℚ_[p]).localPolynomial ℤ_[p]`,
`Module.rank ℤ E.toAffine.Point`, `LSeries.IsContinuationOn`, `CuspForm ((Gamma0 N).map (mapGL ℝ)) 2`
with Mathlib's slash by `frickeGL ℝ N`, `Chebyshev.theta`, `TauCeti.ZeroFreeRightOf`.
