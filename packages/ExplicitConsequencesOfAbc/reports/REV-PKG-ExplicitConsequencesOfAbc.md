<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37605#issuecomment-7820758921 -->
Review (claude) of 5fcb0dc

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The field is number theory and the subject (abc, Szpiro, Faltings height) is standard, but the published-mathematics test fails as the package stands: every headline target and every constant is located in AAC26 only, a GitHub repository of machine-written Lean proofs (commit 91ea0fd, 2026, Apache-2.0), unrefereed; no refereed source found in the README or the manifest. The repository's authors are Alpöge and Sutherland; no cited item is attributed to the package's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 21 passages compared with 1 source (the 15 sampled sections, the constants of 3.2, three docstrings of `Suggested.lean`, the added unit and the Summary; the cited AAC26 files carry code and one docstring, no prose), none shared; one line of `Suggested.lean` coincides with a line of the source, the quantifier line of `AbcBound`, which is also the pinned Tau Ceti's; no declaration name is shared. Largest share AAC26, 34 of 34 source lines; contents compared with the folder tree of AAC26 projects 05 and 10: independent (the folder MinimalDiscriminants alone feeds Layers 1, 4, 5, 6, 7, 8 and 10).

**Research link:** The headline targets make explicit the implication from abc to modified Szpiro that EllipticCurves Layer 8 states qualitatively, and bound the conductor exponents that NeronModelsAndSemistableAbelianVarieties §5.3g takes from Serre (1987) and Brumer–Kramer (1994); this rests on the README and that supplier's text. The README's own source is AAC26 (2026) alone.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: every headline target rests on one unrefereed, machine-written Lean repository (AAC26); the README cites no refereed source. The package is accepted: no finding. All 34 sections, the supplier addition and the 13 Lean declarations were recomputed and hold; `Suggested.lean` elaborates with `sorry` as its only warning, and the 15 sampled source locators agree with the files they name. There are four small corrections and two format notes, none blocking.

## C01 — The two divisibilities `T(W) ∣ N(W) ∣ 1728·T(W)` are equivalent to the three cases of 9.2 only together with Tau Ceti's two lemmas, which the sentence does not say

In the Lean paragraph of 9.2 (line 774) the README says that, through the exponent of `p` in `N(W)`, the two divisibilities "are equivalent to the three cases above"; the docstring of `tameDivisor_dvd_conductor_and_conductor_dvd_mul` says "Equivalently" of the third case alone. A reader who takes the Lean statement as the whole of 9.2 loses the first two cases at 2 and 3. Take `p = 2 ∤ Δ` and suppose `f₂ = 3`: then `T(W)` has no factor 2, `T ∣ N` holds and `2³ ∣ 1728`, so both divisibilities hold while the case `f_p = 0` fails; likewise `f₃ = 2` at a multiplicative prime 3 passes both. What excludes these is `WeierstrassCurve.IsGlobalMinimal.dvd_absNorm_algorithmicConductor_iff` and `WeierstrassCurve.IsGlobalMinimal.sq_dvd_absNorm_algorithmicConductor_iff` (`TauCeti/AlgebraicGeometry/EllipticCurve/TateAlgorithm/Reduction/Conductor.lean`), which the route already names.

Smallest change: "Together with the first two cases, which are Tau Ceti's `…dvd_absNorm_algorithmicConductor_iff` and `…sq_dvd_absNorm_algorithmicConductor_iff`, they are equivalent to the bound of the third case", and the same clause in the docstring.

## C02 — The unit added to EllipticCurvePeriodsAndModularParametrizations (1.7) uses that ℘ is two-to-one, which its needs line leaves to the words "degree two"

The proof of 1.7 says that `X` takes every value outside the three roots exactly twice, "at `z` and at the representative of `−z`", because `℘_L` "has degree two on `ℂ / L.lattice`"; the needs line cites only `PeriodPair.weierstrassPoint_surjective`. An implementer cannot tell from it which declaration gives the injectivity on a half parallelogram. The pinned Tau Ceti has exactly this: `PeriodPair.weierstrassP_eq_weierstrassP_iff` (`TauCeti/Analysis/SpecialFunctions/Elliptic/AdditionTheorem.lean`: off the lattice, `℘ z = ℘ w` iff `z − w` or `z + w` is a period), and the surjectivity of ℘ itself is `PeriodPair.exists_weierstrassP_eq` (`TauCeti/Analysis/SpecialFunctions/Elliptic/Uniformization.lean`).

Smallest change: add `PeriodPair.weierstrassP_eq_weierstrassP_iff` to the needs line of the unit (and, if wished, replace the point-map surjectivity by `PeriodPair.exists_weierstrassP_eq`). The needs line also lists 1.3, which only the last Check uses; say "1.3 for the Check".

## C03 — Two source lines name a file that holds only part of what the section states

In 1.2 (line 80) the source line is P5/MD/JInvHxdef.lean alone. That file has (b), the sums of `max(0, ±ord_v y)·log N(v)` bounded by the height (AAC26, JInvHxdef.lean, the two lemmas before the theorem, extraction lines 207–224), but no norm identity for an integer; (a) is used by the source only for `m = 6`, inside the proof in P5/MD/HeightOneSpectrumLog.lean (AAC26, HeightOneSpectrumLog.lean lines 313–322, through `Algebra.norm ℚ 6 = 6^d`). Add that file to the source line of 1.2, with "for m = 6".

In 6.2 (lines 544–546) "the bound of the source's statement file" with the constant 72 is said of all three quantities. ST/SzpiroConjecture.lean, the statement file the source line cites, bounds `δ(W)` only (its predicate has `logMinDisc` on the left); the three bounds with 72 are in ST/SzpiroConjectureSharp.lean (for `C₂`) and, for a general `C`, in P5/SA/CorollariesCondition.lean with P5/AS/SzpiroIndex.lean. Add ST/SzpiroConjectureSharp.lean to the source line of 6.2, or say "statement files".

## C04 — The Scope says the radical inequality for binary forms is planned under a name that exists nowhere, and does not name the open roadmap that states it over ℚ

Under "Not here" (line 917) the inequality for values of binary forms is "planned under the name EffectiveRothRidoutAndSubspaceTheorems", which is neither on main, nor an open roadmap, nor a board package. A reader looking for the homogeneous statement is sent nowhere, while the open roadmap TruncatedCountingAndTheAbcConjecture states it: its §2.1 defines `N_F(s, t) = log rad F(s, t)` and the Form-abc inequality `(r − 2 − ε)·h(s, t) ≤ N_F(s, t) + C`, and its §2.3 is Langevin's theorem over ℚ. The two meet exactly at `F = ℚ`: for `x = s/t` in lowest terms and `G = Y·f^h` (degree `deg f + 1`), the primes counted by `N_f(x)` of 3.1 are those dividing `t·f^h(s, t)`, so `N_f(s/t) = N_G(s, t)` and the inequality of `P` is the Form-abc inequality of `G` with an explicit constant. For `f = X(X − 1)`, `x = 1/9`: `G = XY(X − Y)`, `G(1, 9) = −72`, both sides `log 6`.

Smallest change: one sentence there, saying that the qualitative statement for forms over ℚ is TruncatedCountingAndTheAbcConjecture §§2.1, 2.3, that 3.1 at `F = ℚ` is its inequality for `Y·f^h`, and that this roadmap neither uses nor restates it. No ownership changes: the objects differ (a form at coprime integers there; a polynomial at an element of a number field, with explicit constants, here).

## N01 — 5.1(c) uses `T(c₄, Δ)` of 8.1, a later section, and `algorithmicConductor_dvd_minimalDiscriminantIdeal` in (b); the needs line of 5.1 lists neither. `T` is defined in the Conventions, so no cycle arises: add "8.1 (the definition of T, for (c) only)" and the declaration.

## N02 — The heading of 6.4 ("The constants of the source's statement files, and computability") names the source rather than the mathematics; "The bounds with the named constants, and computability" would say what the section holds. Likewise "as in the source" in the Conventions on towers.

## Verified sound

**Elaboration.** `lake env lean` on `packages/ExplicitConsequencesOfAbc/Suggested.lean` at the pins: four warnings, all `declaration uses sorry` (lines 122, 139, 158, 170); no error, no `set_option`, no `lemma`, no sorry'd data (9 definitions with real bodies, 4 theorems). The elaborated types of all 13 declarations were compared with the README statements: nothing lost a binder; `AbcBoundOfDegree` and `szpiro_of_abcBoundOfDegree` share the universe `u`; 6.2 carries `0 ≤ C`, `finrank ℚ F = d` and `[W.IsElliptic]`; 10.1(a) carries `0 < ε < 1/5`, `1 ≤ K`.

**Padding probe.** Each of the four theorems was tried on a copy with `rfl`, `simp`, `infer_instance`, `norm_num` and `exact?`: none closes. No definition is unused by a stated theorem.

**Headline theorems.** From the Summary: slope `6 + 1/(m+1)` under S (6.2, stated); covolume bound (7.1, stated); Faltings-height bounds 7.2, 7.3, 10.1(b) (not statable: no Faltings height in the pinned Mathlib or Tau Ceti, nor in the `Suggested.lean` of ArakelovGeometryAndAbelianHeights or EllipticCurvePeriodsAndModularParametrizations; the module docstring says so); modified Szpiro over ℚ (10.1(a), stated); conductor exponents (9.2, stated).

**Supplier addition.** The unit 1.7 was appended to a copy of `TauCetiRoadmap/EllipticCurvePeriodsAndModularParametrizations/Suggested.lean`: it elaborates there, on that file's own `periodLattice`. Its id is the next free one after 1.6; it has no record line and no source line; the statement follows from its route (checked below); nothing of the kind is in the supplier, the pinned libraries or any open roadmap (searched by object: covolume as an integral).

**Dependency check.** `depcheck: 39 roadmaps, 128 edges, 0 problem(s)`: no UPWARD or CYCLE line.

**Library declarations opened at the pins** (the Mathlib and Tau Ceti of the lake manifest): every one of the 91 names of the Mathlib and Tau Ceti contracts is declared in the file the README gives. Read in full: `TauCeti.abcConjecture_iff_nat` (its inner statement is the body of `AbcBound`), `WeierstrassCurve.IsGlobalMinimal.dvd_six_of_pow_dvd` (`u⁴ ∣ 27c₄`, `u⁶ ∣ 54c₆` give `u ∣ 6`, over any Dedekind domain: covers 4.3 and 8.3), `WeierstrassCurve.IsGlobalMinimal` (minimal at every height-one prime), `WeierstrassCurve.algorithmicConductor`, the three `absNorm_algorithmicConductor` lemmas, `WeierstrassCurve.IsTateTerminal` and `IsTateOddStage`/`IsTateEvenStage`, `ReductionSymbol.componentCount`, `IsTateTerminal.pow_componentCount_add_one_dvd_Δ`, `WeierstrassCurve.Affine.index_nonsingularReduction_le_componentCount` (Henselian valuation ring), `tamagawaNumberAt`, `tamagawaProduct`, Mathlib's `HasGoodReduction`, `HasMultiplicativeReduction`, `HasAdditiveReduction`, `WeierstrassCurve.minimal`, `WeierstrassCurve.periodLattice` and `covolume_variableChange_periodLattice`.

**Cross-roadmap citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.1 | DiophantineApproximationAndTranscendence §0.2 | yes, main | yes | absolute height invariant under field embeddings |
| 4.1 | EllipticCurves §4.1, §4.4 | yes, main | yes | reduction predicates; Ogg exponent `v(Δ) − m + 1` |
| 5.1, 8.3 | EllipticCurves Layer 4.5a, 4.5b | yes, main | yes | headings and scope read; 4.5b not read line by line |
| 7.1, 10.1 | EllipticCurvePeriodsAndModularParametrizations §1.7 | the unit this package adds | yes | reviewed as part of the package |
| 7.1 | EllipticCurvePeriodsAndModularParametrizations §1.1 | yes, main | yes | lattice pinned by `g₂ = c₄/12`, `g₃ = c₆/216` |
| 7.2 | EllipticCurvePeriodsAndModularParametrizations §5.2 | yes, main | yes | the lattice expression, for every elliptic equation, invariant under changes of variables |
| 7.2, Conventions | ArakelovGeometryAndAbelianHeights §3.1 | yes, main | yes | Faltings height, Faltings normalisation |
| 10.1 | EllipticCurvePeriodsAndModularParametrizations §2.6, §5.1 | yes, main | yes | Néron lattice = period lattice of a globally minimal equation; `h = −½ log covol` |
| 8.2, 8.3, 9.2 | EllipticCurves Layer 8 | yes, main | yes | minimal pair, qualitative statements |
| 9.1, 9.2 | TameSzpiro §1.2 | yes, open roadmap (new folder) | yes | exponent exactly 2 at additive reduction, 2 and 3 units, perfect residue field, `R` not assumed complete |
| 9.1, 9.2, 10.2 | EllipticCurves §4.4, §4.2 | yes, main | yes | |
| 10.3 | AnalyticNumberTheoryPartI §3.1c | yes, main | yes | hypotheses `a + 1 ≤ D·p^(aε)` for `p ≤ B`, `a + 1 ≤ p^(aε)` for `p > B`; used with `ε = 1/k`, `D = 2k`, `B = 2^k` |
| Scope | NeronModelsAndSemistableAbelianVarieties §§5.3b, 5.3e, 5.3g | yes, main | yes | not a supplier; the bounds quoted are those of §5.3g |

**Adversarial table** (values computed here).

| statement | instances | values on each side | result |
|---|---|---|---|
| 1.1 Lean `archimedeanHeight` | `1 + i` in ℚ(i); `3/2` in ℚ | `(1/2)·2·log √2 = (log 2)/2`; without the multiplicity `(log 2)/4`. `log 2 + log(3/2) = log 3` | sound |
| 1.2 | ℚ(i), m = 2; ℚ(√2), m = 6; y = 1/2 | `2·log 2 = 2·log 2`; `2 log 2 + log 9 = 2 log 6` (3 inert: 2 is a non-residue mod 3); `0 = h_fin(2)` | sound |
| 1.3, Lean `logRadical` | `1/9`; `−1` over ℚ and ℚ(i); `x = 0` | `log rad(1·8·9) = log 6`; `log 2` and `(log 2)/2`; at 0 every valuation is `0 ≠ 1`, infinite support, finsum 0 | sound; junk value as documented |
| 2.1(b) | d = 0, d = 1, n = 0 | d = 0: `M₂ = M₁²`; d = 1: `M₁ = M₂ = 24^160·4`; `M₁² ≤ 2^M₁` from `M₁ ≥ 16`; `T₂(M₂) ≤ T₂(2^M₁) = T₃(M₁)` | sound |
| 2.2(b), (c) | `1 + 1 = 2`; `12 + (−3) = 9` | `2 ≤ K·2^(1+ε)`; reduced `4 = 1 + 3`, rad 6, `12 ≤ 3K·6^(1+ε)` | sound |
| 2.3(c), (e) | d = 2, ε = 4; d = 1 | `(1+ε)/d = 5/2 > 2`: the particular case needs `ε ≤ 1`; d = 1: `D_ℚ = 0`, S and N coincide, `x = a/c` gives `log c ≤ (1+ε) log rad(abc) + C` | sound |
| 3.1 | `X² + 1` at 2; `X²` at `2^k`; `X(X−1)` at 1/9; a constant | `log 5`; `N_f = log 2` against `k log 2` (excluded: not separable); `log 6`; left side `≤ 0` | sound |
| 3.2 against the source | `q₁(1,1)`, `q₂(1,1)`, `q₄(1,1)`, `q₆(1,1)`, `D_pol(0,H,n)` | 3, 108, 4, 4, `n + 1`; all fifteen `qᵢ`, the step `s⁺` and both recursions agree term by term with FS/BuchiProblem.lean | sound |
| 3.3 reduction | δ = 1/(D_pol+1), C′ ≥ 0 | `(1+δ)(rad + d_F) + C′ ≤ (1+δ)(rad + d_F + C′)`, so `B = d_F + C′(d, D_pol)` | sound |
| 4.1(b) `f ≤ m` | v(Δ) = 1, v(c₄) > 0 | `v(1728) = 0`: `v(c₆²) = 1` odd. Residue char 3: terms `≥ 2, 0 or ≥ 3, ≥ 3, ≥ 3`. Residue char 2: `v(a₁), v(a₃) ≥ 1`, terms `≥ 4, 6, 4, 5` | sound, no perfect residue field needed |
| 4.3 | `y² = x³ − x` at 2; `y² = x³ + 5⁵` at 5; `y² = x³ − 625x` at 5 | `t = 1 ≤ s = 1`; `t = 0`; `t = 1 > s = 0`, not minimal | sound |
| 4.4 | 11a1 at 2, 3, 11, 31; `[1,−1,1,0,0]` at 2 | `7 ≤ 11`; `1 ≤ 4`; `1 ≤ 1`; `1 ≤ 1`; `c₄ = −15, c₆ = −297, Δ = −53`: `1 > 0` without `4s`. Cases: f = 2 forces `α ≥ 8s + 4, β ≥ 12s + 6`; f = 0, s ≥ 1 forces `γ > 24s − 6 ≥ 18s > 6s` | sound |
| 4.6 | `y² = x³ + 5⁵` at 5; `y² = x³ + 1` at 2, 3 | `10 = 5·2`; `4 ≤ 22`, `3 ≤ 22`; `432, 64 ∣ 6¹²` | sound |
| 5.2(a) | 11a1 | `log 5117046 + 6 log 2 = 19.607 ≤ 25.676` | sound |
| 5.3 | 11a1; j = 1728 | `x = −1906624/4348377`, `H = 15.285 + 4.159 = 19.44 ≥ n(W) = 18.62`; `h_fin(j) = 5 log 11 = δ`; `0 ≤ δ` | sound |
| 6.1 (constant 8 for n(W), not the source's 9) | general; 11a1, ε = 1/100, B′ = 0 | `H·(1−5ε)/6 ≤ (1+ε)(φ + 7.5136) + B′`, `n(W) ≤ H`; case `c₄c₆ = 0`: `(12 log 6 + log 1728)/6 = 4.826 ≤ 8 − log 2 = 7.307`; `2.948 ≤ 10.50` | sound |
| 6.2, Lean `szpiro_of_abcBoundOfDegree` | m = 0; general m | `6(1+ε)/(1−5ε) = (6m+7)/(m+1)`; `6/(1−5ε) = 6 + 5/(6m+6) ≤ 41/6`; constant `≤ 8·7 + 7C` (uses `C ≥ 0`); 11a1: `18.62 ≤ 72.79 + 7C` | sound |
| 6.3 | D_F = 0; Σ = {11} | `56 ≤ 56(1 + D_F)`; `φ ≤ (2/d)Σ log N(v)`, slope 7 | sound |
| 6.4 | `C₂(d, 36m+40)`, `A₅(1, 40)`, `C₅(1, 40)` | `T₂(((d+3)!)^160 (36m+42)²)`, `T₂(210000)`, `T₂₀₀(41)`; `T_k(x)` is an iterate, so primitive recursive in `(k, x)` | sound |
| 7.1, Lean `covolume_periodLattice_ge` | `y² = x³ − x`; 11a1; scaling u | cubic `≤ (4 + 1/12 + 1/216)R³ ≤ 5R³` on `|w| < R`, `2π/5 = 1.257 ≥ 1`; `6.875 ≥ 0.144`; `1.8515 ≥ 0.0368`; both sides scale by `|u|²` | sound |
| addition 1.7 | substitution; `y² = x³ − x`; factor 4; scaling | `x = t − b₂/12`: linear coefficient `−(b₂² − 24b₄)/12 = −c₄/12`, constant `(b₂³ − 36b₂b₄ + 216b₆)/216 = −c₆/216`; `ϖ² = 2.62206² = 6.8752`; without the 4 the value is 4 times larger; `|u|⁶·|u|⁻⁴ = |u|²`; 11a1: `b₂ = −4, b₄ = −20, b₆ = −79` | sound |
| 7.2, 7.3 | j = 1728; m = 0, 1 | `S_σ/|σΔ| = max(|j|, |j − 1728|) ≤ 1729 max(1, |j|)`; `(1+ε)/(2(1−5ε)) = (m+3)/(2(m+1))`; `12 + 0.621 ≤ 13`; `12.63 ≤ 14` | sound |
| 8.1, Lean `tameDivisor` | `T(496, −1728·11⁵)`, `T(48, 64)`, `T(x, 1728)` | 132, 4, divides 36 | sound |
| 8.2(a), (b) | (496, 20008); (3, 0); (80, 704) | `g = 2⁶`, `64·5117046 = 327490944`, `4·` that `= 1309963776`; `27 ≤ 9⁵`; `450560 ∤ 225280`; `(|x||y|)⁶ ≤ M⁵` | sound |
| 8.3(a), (b) | `y² = x³ − x`; ε = 1/(36m+41) | `u = 2`, `4096·27 = 110592 = 48³ = 1728·64`; `T(x, x³−y²) ≤ 36·T(W)`; exponents `≤ 7` and `6 + 1/(m+1)` | sound |
| 9.1 | `y² = x³ − 2x` over ℤ₂; `y² = x³ + 5⁵` over ℤ₅ | `Δ = 2⁹`, III, `3 ≤ 9 ≤ 9`; II*, `10 ≤ 10 ≤ 10`. The source's stopping conditions equal Tau Ceti's `IsTateTerminal` at II, III, IV, I₀*, Iₙ* (orders `k+2, k+3, 2k+4` and `k+3, k+3, 2k+5`), IV*, III*, II* | sound |
| 9.2, Lean statement | 11a1; 32a; 256 | `11 ∣ 11 ∣ 19008`; `4 ∣ 32 ∣ 6912`; `f₂ = 9 − 2 + 1 = 8`, `256 ∣ 6912 = 2⁸·27` | sound (C01 on the word "equivalent") |
| 10.1(a), (b), Lean `modifiedSzpiro_of_abcBound` | ε = 1/(n+6); n = 0 | `6(n+7)/(n+1) = 6 + 36/(n+1)`; `K₅^36·(36N)^42`; `−½ log covol ≤ (1/12) log max(|c₄|³, c₆²) ≤ log B` | sound |
| 10.2 | 11a1; 32a; II* | `5 ≤ 5`, `5 ≤ d(11⁵) = 6`; `2 ≤ 6`, `2 ≤ 7`; `1 ≤ 10` | sound |
| 10.3, 10.4 | k = 1; k = 2, n = 720; `a > k` | `d(n) ≤ 4n`; `30 ≤ 256·26.8`; `2k·2^(a/k) ≥ 2a ≥ a + 1`; at most `2^k` primes below `2^k` | sound |

**Source sample.** All 15 sampled sections were read against the AAC26 files they cite (the README cites 41 files in all; those of the sampled sections were opened, the theorem and definition statements read, not every proof): 1.2 (C03), 1.3 (the logarithmic radical of ST/AbcInequalityFields.lean, same set of primes), 2.3 (S and N are the two predicates of P5/AS; `C₁`, `C₂`, `A₅`, `K′` as stated), 3.3 (one-field statement proved in P5/PVR/Corollaries6.lean, reduction in Corollaries12.lean, with `B` and `C′(d, D_pol) + C_pol` as stated), 4.3, 4.6 (the local bound `m ≤ 10 + 12·v(6)` is a lemma of HeightOneSpectrumLog.lean), 5.3, 6.1 (the source has 8 for `max(δ, h(j) − log 1728)` and 9 for `n(W)`, as the README says), 6.2 (C03), 6.3, 6.4, 7.1 (lower bound and the equality with the area of a period pair, in TwoCubic.lean), 8.3, 10.2, 10.4. P5/MD/TwoCubic.lean and P10/MD/WeierstrassCurveHeightOneSpectrum.lean are byte-identical to the files of the same name in the other project.

**Downstream use.**

- Downstream use: slope `6 + 1/(m+1)` under S (6.2; Summary and Downstream consumers), 6 clauses: number field of degree d → Mathlib `NumberField`, `Module.finrank`; predicate S → 2.3 `AbcBoundOfDegree` (1.3 `logRadical`, Mathlib `absLogHeight₁`, `NumberField.discr`); `δ(W)` → 5.1 `logMinimalDiscriminant` on Tau Ceti `minimalDiscriminantIdeal`; `φ(W)` → 5.1 `logTameConductor` (4.1 `tameExponent` on Mathlib's reduction predicates); `h_∞(j)` → 1.1 `archimedeanHeight`; constant `7C + 56` → 6.1. Stated in `Suggested.lean`.
- Downstream use: modified Szpiro over ℚ with the conductor (10.1(a); Summary), 4 clauses: Q(ε, K) → 2.2 `AbcBound`; globally minimal over ℤ → Tau Ceti `IsGlobalMinimal`; N(W) → Tau Ceti `algorithmicConductor` with `Ideal.absNorm`; the bound → 8.3(a) with 9.2. Stated in `Suggested.lean`.
- Downstream use: Faltings height bounds (7.2, 7.3, 10.1(b)), 3 clauses: `h_Fal` → ArakelovGeometryAndAbelianHeights §3.1 (no carrier at the pins: not statable, as the docstring says); lattice expression → EllipticCurvePeriodsAndModularParametrizations §§5.1, 5.2; covolume bound → 7.1 with the added §1.7.

**Duplication and overlap.** No declaration of `Suggested.lean` has the fully qualified name of a declaration in a roadmap that can be read; none restates a pinned theorem (`AbcBound` is, as the README says, the inner statement of `TauCeti.abcConjecture_iff_nat` with the constant fixed, a definition needed to state 10.1). No open pull request changes this roadmap, drops an id it cites, or adds the id 1.7 to the supplier. TameSzpiro §3.1 is a different conditional bound (by reduction class at `p ≥ 5`, with products `U`, `P`), and it owns the exponent 2 at tame additive primes, which 9.1 and 9.2 cite. Planned roadmaps named in the README: ExplicitConsequencesOfAbcPartII is a board package; EffectiveAbcInequalities and EffectiveRothRidoutAndSubspaceTheorems exist nowhere and are named as planned only (C04).

Overlap check: read TameSzpiro, TruncatedCountingAndTheAbcConjecture, EllipticCurves, EllipticCurvePeriodsAndModularParametrizations, ArakelovGeometryAndAbelianHeights; exponent 2 at additive reduction with 2 and 3 units: TameSzpiro (cited); period lattice, its covolume identity and the lattice formulas for the Faltings height: EllipticCurvePeriodsAndModularParametrizations (cited, one unit added); Faltings height: ArakelovGeometryAndAbelianHeights (cited); qualitative abc and Szpiro statements: EllipticCurves Layer 8 (cited); truncated counting of a binary form over ℚ: TruncatedCountingAndTheAbcConjecture (not used; C04); nothing owned twice.

Source independence: 21 passages compared with 1 source (the 15 sampled sections, the constants of 3.2, three docstrings of `Suggested.lean`, the added unit and the Summary; the cited AAC26 files carry code and one docstring, no prose), none shared; one line of `Suggested.lean` coincides with a line of the source, the quantifier line of `AbcBound`, which is also the pinned Tau Ceti's; no declaration name is shared. Largest share AAC26, 34 of 34 source lines; contents compared with the folder tree of AAC26 projects 05 and 10: independent (the folder MinimalDiscriminants alone feeds Layers 1, 4, 5, 6, 7, 8 and 10).

Research link: The headline targets make explicit the implication from abc to modified Szpiro that EllipticCurves Layer 8 states qualitatively, and bound the conductor exponents that NeronModelsAndSemistableAbelianVarieties §5.3g takes from Serre (1987) and Brumer–Kramer (1994); this rests on the README and that supplier's text. The README's own source is AAC26 (2026) alone.

Scope: POSSIBLY OUT OF SCOPE — the field is number theory and the subject (abc, Szpiro, Faltings height) is standard, but the published-mathematics test fails as the package stands: every headline target and every constant is located in AAC26 only, a GitHub repository of machine-written Lean proofs (commit 91ea0fd, 2026, Apache-2.0), unrefereed; no refereed source found in the README or the manifest. The repository's authors are Alpöge and Sutherland; no cited item is attributed to the package's author.

## Not verifiable

- The one-field statement of 3.3 with the exact constants `D_pol`, `C_pol`: the statement and the constants agree with the source (P5/PVR/Corollaries6.lean, FS/BuchiProblem.lean), but the induction was not re-derived, and that the repository compiles was not checked here.
- The upper bound of 9.1 at `p = 2` and `p = 3`: the statement is the source's (P10 TamagawaNumbers/NonsingularPoints.lean, proved in HcoverHsing2.lean), its stopping conditions were compared with Tau Ceti's, and the bound agrees with the values `f₂ ≤ 8`, `f₃ ≤ 5` quoted by NeronModelsAndSemistableAbelianVarieties §5.3g; the case analysis itself was not re-derived.
- The numerical values `covol ≈ 1.8515` and `h_Fal ≈ −0.3080` of 11a1 were taken from EllipticCurvePeriodsAndModularParametrizations (Worked examples), not recomputed; `ϖ² ≈ 6.8752` was.
- EllipticCurves Layer 4.5b was read by its heading and scope, not line by line.

## Source issues

- none

## For the human reviewers

- **Scope.** All 34 source lines of `packages/ExplicitConsequencesOfAbc/README.md` cite AAC26 only (`sources.toml`: machine-written, unrefereed, GitHub). Classical refereed sources for these statements are not cited.
- **Scope.** The source's files assert the predicates as theorems (P5 `SzpiroConjecture/ExplicitConstants/IntegerConstant.lean` derives S, N and Q with the named constants); the README treats them as hypotheses throughout and asserts none.
- **Licence.** `AbcBoundOfDegree` in `Suggested.lean` has the shape and binder names (`d ε C`, `F`, `x`) of `SharpInequalityAt` in AAC26 `statements/AbcInequalityFields.lean`; the names differ. Repository AndrewVSutherland/alpoge-anon-claude, Apache-2.0.
- **Licence.** Section 3.2 restates the fifteen constants of AAC26 `further/statements/BuchiProblem.lean` in its own notation; they are needed to state 3.3.
- **Supplier.** TameSzpiro, cited for §1.2, is an open pull request adding a new roadmap; this package merges after it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5fcb0dc4479c8ca107c9259efb54ad03c8a085f5", "job": "REV-PKG-ExplicitConsequencesOfAbc", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
