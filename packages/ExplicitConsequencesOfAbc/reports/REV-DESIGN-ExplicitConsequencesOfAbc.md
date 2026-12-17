<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37511#issuecomment-7816188065 -->
Review (claude) of d38a5d2

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: number theory (abc, Szpiro, elliptic curves). The only source of every headline target and of the predicates S, N and P is AAC26, a GitHub repository of machine-written Lean, unrefereed (venue read from the repository's files and the manifest). No refereed source is cited; I searched the README and the manifest for one and found none.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 21 passages compared with 1 source (33 files of AAC26), none shared in wording (the source is Lean code and the README is prose); largest share AAC26, 34 of 34 locators; contents compared with the file tree of AAC26: independent (no layer corresponds to a folder).

**Research link:** the headline targets are the published statements of the Alpöge–Anonymous–Claude Lean development (Alpöge; readable edition Sutherland, 2026), made conditional on explicit abc predicates; they give Oesterlé's implication from abc to modified Szpiro, which Tau Ceti has qualitatively, with constants. Rests on the README and on AAC26.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The conductor exponent at additive reduction when 2 and 3 are units has two owners, and the scope paragraph says the general statement needs a theory that the other owner does without

   A reader who wants "the algorithmic exponent is exactly 2 at additive reduction away from 2 and 3" finds it planned twice, at two generalities, and is told here that the wider one is out of reach. Section 9.1 states, for `ℤ_p` and `ℤ_(p)` and every prime `p`, that a stopping equation of an additive symbol has `componentCount(s) + 1 ≤ ord_p Δ ≤ componentCount(s) + 1 + ord_p 1728`; for `p ≥ 5` this is the equality `ord_p Δ = componentCount(s) + 1`, and 9.2 draws from it "the tame conductor and the algorithmic conductor have the same exponent at every p ≥ 5" (lines 761 and 783). The open pull request that adds the roadmap TameSzpiro (#5539) states the same result in its §1.2: for a discrete valuation ring with perfect residue field in which 2 and 3 are units, "prove that the exponent at additive reduction is exactly two", derived in its §1.1–§1.2 from `d = d_s` on each additive row and `d_s + 1 − m_s = 2`, with no completeness assumed. That is the case `p ≥ 5` of 9.1 and 9.2, over every such ring and not only over `ℤ_(p)`.

   The scope paragraph (line 931) then says that the bound `f ≤ 2 + v(1728)` over a general discrete valuation ring "would need the identification of the algorithmic exponent with the Artin conductor". When 2 and 3 are units, `v(1728) = 0` and TameSzpiro §1.2 obtains the bound from Tate's algorithm alone, so the sentence is too strong as written.

   The smallest change: in 9.1 and 9.2 cite TameSzpiro §1.2 for the case in which 2 and 3 are units (it is a new roadmap's pull request, so it may be a supplier), and keep as this roadmap's own content the cases `p = 2` and `p = 3`, where the work is; or keep the statement for all `p` and say in Scope and ownership that TameSzpiro §1.2 states the case with 2 and 3 units over every discrete valuation ring with perfect residue field, with one of the two citing the other. In either case restrict the sentence at line 931 to residue characteristics 2 and 3. Tested on `y² = x³ + 5⁵` over `ℤ_(5)` (type II*, nine components, `ord₅ Δ = 10`): both texts give exponent `10 − 9 + 1 = 2`.

**Summary.** Possibly out of scope: every headline target rests on one unrefereed, machine-written Lean repository; no refereed source is cited for any of them. The mathematics of the design is sound: I recomputed every statement of the fifteen sampled sections and all four headline theorems and found no false statement, and every cited library declaration and supplier section exists and states what is used. One finding blocks: the exponent of the algorithmic conductor at additive reduction in residue characteristic at least 5 is also owned by the open roadmap TameSzpiro, which states it over a wider class of rings, and the scope paragraph here says that such a general statement needs the Artin conductor. There are three small corrections and two format notes, none blocking.

## C01 — The route of 4.1(b) for `f ≤ m` cites lemmas that assume a perfect residue field, which 4.1(b) does not

An implementer following the route cannot apply it at the generality stated. Layer 4 assumes only that `6 ≠ 0` in the fraction field, and 4.1(b) (line 332, route at line 337) proves `f ≤ m` from `WeierstrassCurve.algorithmicOggExponent_le_localMinimalDiscriminantValuation` and the iff statements of (c). In `TauCeti/AlgebraicGeometry/EllipticCurve/TateAlgorithm/Reduction/Curve.lean` these stand under `variable [PerfectField (ResidueField R)]`, the hypothesis that only 4.1(c) carries. The statement itself is true without it, by a direct argument: `f ≤ m` only says that `m = 1` excludes additive reduction. If `v(Δ) = 1` and `v(c₄) > 0` on a minimal model, then `c₄³ − c₆² = 1728Δ` gives `v(1728) ≥ 1`; in residue characteristic 3, `v(b₂) > 0` and every term of `Δ = −b₂²b₈ − 8b₄³ − 27b₆² + 9b₂b₄b₆` other than `8b₄³` has valuation at least 2, so `v(Δ) ∈ {0} ∪ [2, ∞)`; in residue characteristic 2, `v(a₁), v(a₃) > 0` and all four terms have valuation at least 4. Replace the citation by this argument, or move `f ≤ m` under the hypothesis of (c). The same applies to the entry `WeierstrassCurve.algorithmicOggExponent` in the needs line of 4.1: only (c) uses it.

## C02 — Two attributions to the source are the wrong way round in Layer 7

A reader is told that the comparison of the area integral with the covolume is not in the source, and that the bound of 7.2 is this roadmap's. The route of 7.1 ends "the identification with the covolume is not the source's" (line 625), and 7.2 is headed "Route (ours)" (line 641). The file the two sections cite, P5/MD/TwoCubic.lean, states both: that its area integral equals `abs(Im(ω₁·conj ω₂))` for a period pair with `g₂ = c₄/12` and `g₃ = c₆/216` (AAC26, TwoCubic.lean, the proposition on the area and a period pair; line 139 of the extraction), and that twelve times its height is at most its `δ + h_∞(j)` plus `log 1729` (line 158). What is this roadmap's own is the statement for Tau Ceti's `WeierstrassCurve.periodLattice` and for the Faltings height of the supplier roadmaps. Say that instead.

## C03 — Three roadmaps named as owners or consumers exist nowhere

A reader who looks for ExplicitConsequencesOfAbcPartII, EffectiveAbcInequalities or EffectiveRothRidoutAndSubspaceTheorems finds nothing: none is on main, in an open roadmap pull request, in the merge order or among the board's packages (searched by name in the roadmap repository at main and at the 341 open heads). The sentences "belong to EffectiveAbcInequalities", "belongs to EffectiveRothRidoutAndSubspaceTheorems" and "belong to ExplicitConsequencesOfAbcPartII" (lines 926–930), and the entries of Downstream consumers (lines 903–904), give ownership to them. Say that these subjects are outside this roadmap and planned under those names.

## N01 — The table "Numbering used by the consumers" asks later roadmaps to cite numbers that are not sections of this README

Lines 41–66 map a "filed numbering" (§1–§18) to the sections here; "filed" is a process word, and a citation `ExplicitConsequencesOfAbc §12` would resolve to no heading. Consumers would cite 6.2–6.4 directly; the table could then go, or keep its content without "filed".

## N02 — Two library facts are mentioned without their names

The Check of 10.3 (line 861) refers to "Tau Ceti's d(n) ≤ 2√n": it is `Nat.card_divisors_le_two_mul_sqrt` in `TauCeti/NumberTheory/Divisors.lean`. The contract line for `NumberField.prod_abs_eq_one` says "used in 1.1", whose route does not use it.

## Questions for the author

- 9.1 and 3.3 each rest on a proof that exists only in the cited Lean development. For 9.1 the literature has the bound `2 + 3v(3) + 6v(2)` for the conductor exponent (Lockhart–Rosen–Silverman; Brumer–Kramer) and tables of `v(Δ)` by Kodaira type at 2 and 3 (Papadopoulos). I did not open these texts. Would one of them serve as a second locator for the upper bound of 9.1?
- 1.1 cites P5/MD/JInvHxdef.lean for "the decomposition of the height by places". The part of the file I read holds lemmas on the additive valuation at a finite prime; is the decomposition `h = h_fin + h_∞` stated there, or only used?

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 `h = h_fin + h_∞` | `3/2` in ℚ; `1 + i` in ℚ(i) | `log 2 + log(3/2) = log 3`; `h_∞(1+i) = (1/2)(2·log √2) = (1/2)log 2`, without multiplicity `(1/4)log 2` | holds | none |
| 1.2(a) | ℚ(i), m = 2; ℚ(√2), m = 6 | `2·log 2 = 2·log 2`; 3 inert (2 is not a square mod 3), `2 log 2 + log 9 = 2 log 6` | holds | none |
| 1.3(b), (c) | `−1` in ℚ and ℚ(i); `1/9` | `log 2`; `(1/2)log 2`; `rad(1·8·9) = 6`, `h = log 9` | holds | none |
| 2.1(b) `C₂ ≤ C₁` | d = 0; d = 1, n = 0 | d = 0: `M₂ = 6^160(n+2)² > M₁ = 6^80(n+2)` but `M₂ = M₁² ≤ 2^M₁`; d = 1: `M₁ = M₂ = 24^160·4` | holds | none |
| 2.2(b), (c), (d) | `1 + 1 = 2`; `12 + (−3) = 9`; ε = 0 | `K ≥ 2^(−ε)`; reduced `4 = 1 + 3`, `rad = 6`, `12 ≤ 3K·6^(1+ε)`; `c/rad ≥ 2^(n+1)/3` for `1 + (3^(2^n) − 1)`; (d) is the right side of `TauCeti.abcConjecture_iff_nat` word for word | holds | none |
| 2.3(c), (e) | d = 2, ε = 4; d = 1 | `(1+ε)/d = 5/2 > 2`; over ℚ `D = 0`, S and N coincide, `x = a/c` gives `log c ≤ (1+ε)log rad(abc) + C` | holds | none |
| 3.1 predicate P, N_f | `X² + 1` at 2; `X(X−1)` at `1/9`; `X²` at `2^k`; deg ≤ 1 | `N_f = log 5`; `log 6 = rad_ℚ(1/9)`; `N_f = log 2` against `h = k log 2`; left side `≤ 0 ≤` right side (`C ∈ ℕ`) | holds; agrees with the source's predicate (poles of x counted, `L/d + C`) | none |
| 3.2 constants | all of q₁–q₁₅, s⁺, Φ, Ψ against FS/BuchiProblem.lean; `(e,H) = (1,1)`; e = 0 | each formula equal to the source's after expanding squares (`(2(e+1))² = 4(e+1)²`, `((…)^e)² = (…)^(2e)`); `q₁ = 3, q₂ = 108, q₄ = 4, q₆ = 4`; `D_pol(0,H,n) = n + 1`; closed form (a) checked by unfolding one step | holds | none |
| 4.2 | 11a1 at 2, 3, 11 | `(3α, 2β, m+o) = (12, 6, 6), (0, 0, 3), (0, 0, 5)`; `v₂(x) = 6`, `v₁₁(x) = −5` | holds | none |
| 4.3 | `y² = x³ − x` at 2; `y² = x³ + 5⁵` at 5; `y² = x³ − 625x` at 5 | `t = 1 ≤ s = 1`; `t = 0`; `t = 1 > s = 0`, not minimal (`u = 5`) | holds; `IsGlobalMinimal.dvd_six_of_pow_dvd` has exactly the hypotheses `u⁴ ∣ 27c₄`, `u⁶ ∣ 54c₆` | none |
| 4.4 | the three cases f = 0, 1, 2 redone; 11a1 at 2, 3, 11; `[1,−1,1,0,0]` at 2 | f = 2: failure forces `α ≥ 8s+4, β ≥ 12s+6`, `t ≥ 2s+1`; f = 0, s ≥ 1: failure forces `γ > 24s − 6 ≥ 18s > 6s`; values `7 ≤ 11`, `1 ≤ 4`, `1 ≤ 1`; `c₄ = −15, c₆ = −297, Δ = −53`, `γ + b = 1 > α + β + f = 0` | holds; `4s` needed | none |
| 4.6 | `y² = x³ + 5⁵`; `y² = x³ + 1` at 2, 3 | `m = 10 = 5·2`; `m = 4, 3 ≤ 22`; `v(432) ≤ 12s`, `v(64) ≤ 12s` | holds | none |
| 5.3 | 11a1; j = 1728 | `x = −1906624/4348377`, `H = 15.285 + 4.159 = 19.444 ≥ n(W) = 18.620`; `h_fin(j) = 5 log 11 = δ`; `0 ≤ δ` | holds | none |
| 6.1 | 11a1, ε = 1/100, B′ = 0; case `c₄c₆ = 0`; ε = 1/5 | `2.948 ≤ 10.502`; `(log 2)/2 + 4 log 6 = 7.514 < 8`; `4.826 ≤ 7.307`; left side 0 | holds | none |
| 6.2 (headline 1) | m = 0, 1, 2, 3 | `6(1+ε)/(1−5ε) − 6 − 1/(m+1) = 0`; `6/(1−5ε) = 6.83, 6.42, 6.28, 6.21 ≤ 7`; 11a1: `18.62 ≤ 72.79 + 7C` | holds; equals the source's `7·C(d, 36m+40) + 72` with a smaller constant | none |
| 7.1 | `y² = x³ − x`; 11a1; scaling | cubic `4u³ − (c₄/12)u − c₆/216`, `≤ 4.088R³` on the disc; `6.875 ≥ 0.1443`; `1.8515 ≥ 0.0368`; both sides scale by `abs(u)²` (`covolume_variableChange_periodLattice`) | holds | C02 |
| 7.2, 7.3 (headline 2) | 11a1; m = 0..3 | `−3.70 ≤ 18.62 + 7.46`; `(1+ε)/(2(1−5ε)) − 1/2 − 1/(m+1) = 0`; `1/(2(1−5ε)) ≤ 4/3`; constant `12.621 ≤ 13` | holds | C02 |
| 8.1 | `T(496, −1728·11⁵)`, `T(48, 64)`, `T(0, k)` | `132`, `4`, `rad(k)²` | holds | none |
| 8.2 | `(496, 20008)`; `(3, 0)`; `(80, 704)`; x = 0, y = 0 | `g = 2⁶`, `g·rad = 327490944`, `abs(x)abs(y)T = 1309963776 = 4·` that; `27 ≤ 9⁵`; `450560 ∤ 225280`; `M ≤ T⁵` | holds; non-example fails as it should | none |
| 8.3, 10.1 (headline 3) | `y² = x³ − x`; ε = 1/(n+6) | `u = 2`, `4096·27 = 110592 = 48³ = 1728·64`; exponent `6 + 36/(n+1)`, `K` exponent `6(n+6)/(n+1)`; `B¹²` equals the source's bound | holds | none |
| 9.1 | `y² = x³ − 2x` at 2; `y² = x³ + 5⁵` at 5; the source's table at 2 and 3 | `Δ = 2⁹`, III, `3 ≤ 9 ≤ 9`; II*, `10 ≤ 10 ≤ 10`; source: II `≤ 8`, III `≤ 9`, IV `≤ 10`, I*ₙ `≤ n+12`, IV* `≤ 14`, III* `≤ 15`, II* `≤ 16` at 2 and `5, 6, 7, n+9, 11, 12, 13` at 3, each `componentCount + 1 + ord_p 1728` | holds; stopping conditions compared symbol by symbol with `IsTateTerminal`, equal outside Iₙ | R01 |
| 9.2 (headline 4) | 11a1; `y² = x³ − x`; `y² = x³ − 2x` | `N = 11 = T`; `32 ∣ 6912`; `f₂ = 8`, `256 ∣ 1728·4` | holds | R01 |
| 10.2 | 11a1; `y² = x³ − x`; II* | `5 ≤ 5`, `tam = 5 ≤ 6`; `2 ≤ 6`, `2 ≤ 7`; `1 ≤ 10` | holds; needs only the lower bound of 9.1 | none |
| 10.3 | k = 1, 2; `n = 720` | `d(n) ≤ 4n`; `30 ≤ 256·26.8`; local bounds `a + 1 ≤ 2k·p^(a/k)` and `a + 1 ≤ p^(a/k)` for `p > 2^k` | holds; fits §3.1c with `D = 2k`, `B = 2^k` | N02 |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 1.1 | DiophantineApproximationAndTranscendence §0.2 | yes, main | yes | absolute height |
| 4.1, 9.1, 9.2, 10.2 | EllipticCurves §4.1, §4.2, §4.4 | yes, main | yes | §4.4 assumes a perfect residue field (C01) |
| 5.1, 8.3 | EllipticCurves Layer 4.5a, Layer 4.5b | yes, main | yes | |
| 8.2, 8.3, 9.2 | EllipticCurves Layer 8 | yes, main | yes | minimal pair, algorithmic conductor |
| 7.1 | EllipticCurvePeriodsAndModularParametrizations Layer 1 | yes, main | the area integral is not there; planned as a new section after 1.6 | the planned addition, reviewed below |
| 10.1 | EllipticCurvePeriodsAndModularParametrizations §2.6, §5.1 | yes, main | yes | `neronLattice_eq_of_isGlobalMinimal`; `h = −(1/2) log covol` |
| Conventions, 7.2 | EllipticCurvePeriodsAndModularParametrizations §5.2 | yes, main | yes | the lattice expression is the one quoted |
| Conventions, 7.2 | ArakelovGeometryAndAbelianHeights §3.1 | yes, main | yes | |
| 10.3 | AnalyticNumberTheoryPartI §3.1c | yes, main | yes | its §3.1 gives another constant, so 10.3 is no restatement |

The planned addition (the covolume as an area integral, for Layer 1 of EllipticCurvePeriodsAndModularParametrizations) is not stated in that roadmap, in Mathlib or in Tau Ceti (searched for the integral and for "area"). The statement is right for Tau Ceti's normalisation: `periodLattice` is the lattice of periods of `dx/(2y + a₁x + a₃)`, whose square is the cubic, so the area is `2·∫ abs(cubic)⁻¹`; the integrand is integrable because the roots are simple and the decay is cubic. It belongs to that layer and is stated at its generality.

Dependency check:

    candidate: ExplicitConsequencesOfAbc is not in the merge order yet; checked as if placed after EntropyProfilesAndGaussianModels
    depcheck: 39 roadmaps, 129 edges, 0 problem(s)

Overlap check: read TameSzpiro, TruncatedCountingAndTheAbcConjecture, EllipticCurves, EllipticCurvePeriodsAndModularParametrizations, ArakelovGeometryAndAbelianHeights; shared: the exponent 2 at additive reduction when 2 and 3 are units (TameSzpiro §1.2 and 9.1–9.2 here, R01); nothing else shared (TameSzpiro's bound by reduction class and its primitive radical are other statements than 8.2–8.3; TruncatedCounting leaves the passage from abc to Szpiro to EllipticCurves Layer 8).

Source independence: 21 passages compared with 1 source (33 files of AAC26), none shared in wording (the source is Lean code and the README is prose); largest share AAC26, 34 of 34 locators; contents compared with the file tree of AAC26: independent (no layer corresponds to a folder).

Research link: the headline targets are the published statements of the Alpöge–Anonymous–Claude Lean development (Alpöge; readable edition Sutherland, 2026), made conditional on explicit abc predicates; they give Oesterlé's implication from abc to modified Szpiro, which Tau Ceti has qualitatively, with constants. Rests on the README and on AAC26.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: number theory (abc, Szpiro, elliptic curves). The only source of every headline target and of the predicates S, N and P is AAC26, a GitHub repository of machine-written Lean, unrefereed (venue read from the repository's files and the manifest). No refereed source is cited; I searched the README and the manifest for one and found none.

## Verified sound

- All 34 sections read; the 15 sampled sections and the four headline theorems recomputed (table above). 30 Checks recomputed numerically, all true, and each tells its object from a wrong variant.
- 33 files of AAC26 read at the cited commit; the statements of 2.2, 2.3, 3.1, 3.2, 3.3, 4.3, 4.4, 5.2(b), 5.3, 6.1, 6.4, 7.1, 8.1, 8.2, 8.3, 9.1, 9.2, 10.1 and 10.4 agree with it in hypotheses and constants.
- Every backticked library name and file path of the README (122) resolved at the pins; every file named in the supplier contracts exists. Opened: `IsGlobalMinimal.dvd_six_of_pow_dvd` (MinimalModel/DiscriminantIdeal.lean), `IsTateTerminal`, `isTateTerminal_map_iff`, `IsTateTerminal.pow_componentCount_add_one_dvd_Δ` (TateAlgorithm/Terminal.lean), `IsTateOddStage`, `IsTateEvenStage` (TateAlgorithm/DoubleRoot.lean), `ReductionSymbol.componentCount`, `algorithmicOggExponent` and its iff lemmas (Reduction/Symbol.lean, Reduction/Curve.lean), `algorithmicConductor` and the two divisibility lemmas (Reduction/Conductor.lean), `tamagawaNumberAt`, `tamagawaProduct`, `index_nonsingularReduction_le_componentCount`, `IsMinimalPairNF`, `periodLattice`, `covolume_variableChange_periodLattice`, `AbcConjecture`, `abcConjecture_iff_nat`, `AlgorithmicModifiedSzpiroConjecture`, `absLogHeight₁_eq_div`, and Mathlib's reduction classes.
- Downstream use: Szpiro over number fields with the constant `7·C₂(d, 36m+40) + 72`, 5 clauses: field of degree d → Conventions; `δ(W)` → 5.1; `φ(W)` → 5.1; `d_F` → Mathlib `NumberField.discr`; bound → 6.2, 6.4(a), under S(d, 1/(t+1), C₂(d, t)) of 2.3 as hypothesis.
- Downstream use: modified Szpiro over ℚ with `B = B(1/(n+6), K_(n+5), N(W))`, 6 clauses: globally minimal W → Tau Ceti `IsGlobalMinimal`; `N(W)` → Tau Ceti `algorithmicConductor`, 9.2; `K_(n+5)` → 2.1; size bound → 10.1(a); Faltings height → 10.1(b), 7.1 and the supplier's §§2.6, 5.1; Tamagawa product → 10.2–10.4.
- Downstream use: the predicate P(C) from S, 4 clauses: separable f with coefficients bounded by H → 3.1; `N_f` → 3.1; constants `D_pol`, `C_pol` → 3.2; implication → 3.3 (its one-field statement has no route here).
- No LaTeX delimiters, no machine path, no gap token, no algorithm; this stage has no Lean file, and this lane does not elaborate.

## Not verifiable

- The proofs of the one-field statement of 3.3 and of the upper bound of 9.1 were not checked: they exist only as machine-written Lean in AAC26, which I read for statements and not for proofs.
- 1.1's locator P5/MD/JInvHxdef.lean: read in part (see the question above).
- The files of AAC26 cited only by sections outside the sample (those for 2.1's `K′` and `A₅`, 4.6, 6.3, 10.3) were not opened, apart from those listed above.
- Ownership against the board's other packages: the index of packages under review lists none besides this one.

## Source issues

- none

## For the human reviewers

- Scope: all headline targets and the predicates S, N, P come from AAC26 alone, a GitHub repository of machine-written Lean, unrefereed (`sources.toml`, `version_note`); no refereed source is cited.
- Scope: the names of the authors of AAC26 (Alpöge; Sutherland) were not compared with a pull-request author; the design has no pull request and the brief names none.
- Licence: 3.2 takes over the fifteen constants and two recursions of AAC26 `further/statements/BuchiProblem.lean` as formulas, under new names; the repository is Apache-2.0 by the manifest's note.
- Not tested: the proofs behind 3.3 and 9.1 have no source other than AAC26; whether a target may rest on such a proof alone is yours to decide.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d38a5d29c807395cd77d2c4adcad50c916a42983", "job": "REV-DESIGN-ExplicitConsequencesOfAbc", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
