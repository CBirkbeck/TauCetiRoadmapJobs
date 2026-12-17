<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37605#issuecomment-7821998152 -->
Red team round 1 pass b (claude) of 5fcb0dc

Verdict: accepted

**Source independence:** 9 passages compared with 1 source (17 of its files opened), no prose shared (the source is Lean code without prose; three formal statements coincide in form, see the human reviewers' section); largest share AAC26, 34 of 34 locators; contents compared with AAC26's folder structure: independent (its folder SzpiroConjecture/MinimalDiscriminants of project 05 is spread over Layers 1, 4, 5 and 7, and Layer 2 draws on three of its folders).

**Research link:** The headline targets are explicit forms of "abc implies modified Szpiro" (Oesterlé 1988; Szpiro 1990, the references of the pinned Tau Ceti file `TauCeti/AlgebraicGeometry/EllipticCurve/Szpiro.lean`) and of bounds for the Faltings height, as the Alpöge–Anonymous–Claude development (AAC26, 2026) states them; this rests on the README's summary and on the AAC26 statement files read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the tests of published and of personal mathematics for AAC26 (unrefereed GitHub formalisation; its statement files and projects 05 and 10 carry the four headline targets, read there). Field: number theory. Fit: the lowest rung is the pinned Tau Ceti (Tate's algorithm, algorithmic conductor, period lattice).

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Every stated result, route and Check of the README was recomputed and held; the thirteen declarations of `Suggested.lean` say what the README says; every supplier section cited exists and states what is used; the supplier addition (EllipticCurvePeriodsAndModularParametrizations §1.7) is correctly placed, numbered and true. Six small corrections and one format note, none blocking.

Source independence: 9 passages compared with 1 source (17 of its files opened), no prose shared (the source is Lean code without prose; three formal statements coincide in form, see the human reviewers' section); largest share AAC26, 34 of 34 locators; contents compared with AAC26's folder structure: independent (its folder SzpiroConjecture/MinimalDiscriminants of project 05 is spread over Layers 1, 4, 5 and 7, and Layer 2 draws on three of its folders).

Research link: The headline targets are explicit forms of "abc implies modified Szpiro" (Oesterlé 1988; Szpiro 1990, the references of the pinned Tau Ceti file `TauCeti/AlgebraicGeometry/EllipticCurve/Szpiro.lean`) and of bounds for the Faltings height, as the Alpöge–Anonymous–Claude development (AAC26, 2026) states them; this rests on the README's summary and on the AAC26 statement files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the tests of published and of personal mathematics for AAC26 (unrefereed GitHub formalisation; its statement files and projects 05 and 10 carry the four headline targets, read there). Field: number theory. Fit: the lowest rung is the pinned Tau Ceti (Tate's algorithm, algorithmic conductor, period lattice).

## C01 — The proof of the added §1.7 uses that ℘ takes each value exactly at z and −z modulo the lattice, and its needs line cites nothing for it

In `additions/covolume-area-integral.md` the proof says that ℘_L "has degree two on ℂ / L.lattice" and deduces that X takes every value outside the three roots exactly twice. The needs line cites only the surjectivity (Tau Ceti `PeriodPair.weierstrassPoint_surjective`), which gives "at least once", so an implementer does not see where "exactly at z and −z" comes from. The pinned Tau Ceti has it: `PeriodPair.weierstrassP_eq_weierstrassP_iff` in `TauCeti/Analysis/SpecialFunctions/Elliptic/AdditionTheorem.lean` (for z, w off the lattice, ℘ z = ℘ w exactly when z − w or z + w is a period). The last step, "the area of P is the covolume", is Mathlib `ZLattice.covolume_eq_measure_fundamentalDomain`. Add both names to the needs line of the unit.

## C02 — "Not here" says the radical inequality for binary forms is only planned, while an open roadmap already states its qualitative form over ℚ

The third item of "Not here" (README line 917) sends the binary-form inequality to a planned roadmap. TruncatedCountingAndTheAbcConjecture (an open new roadmap) defines the Form-abc inequality in its §2.1 and proves in §2.3 (Langevin's theorem) that abc is equivalent to it for every squarefree form. For d = 1 the predicate P(C) of 3.1 at a separable f of degree e is that inequality for the form Y·Y^e·f(X/Y) of degree e + 1, with an explicit constant: for x = s/t in lowest terms, N_f(x) = log rad(t·t^e f(s/t)), h(x) = log max(|s|, |t|), and (e + 1) − 2 = e − 1. A reader of Layer 3 is therefore not told where the qualitative statement over ℚ lives. Nothing is duplicated (3.3 is over number fields of degree d, under S, with explicit constants), so one sentence suffices: name TruncatedCountingAndTheAbcConjecture §§2.1, 2.3 as the place of the qualitative inequality over ℚ, beside the planned roadmap for its effective form.

## C03 — Statement 2.2(d) holds by unfolding the definition of Q

Tau Ceti `TauCeti.abcConjecture_iff_nat` has as its right side, token for token, "for every ε > 0 there is C with" the body of `AbcBound ε C` (`TauCeti/NumberTheory/AbcConjecture.lean`). So 2.2(d) asks an implementer for nothing beyond that library theorem. It is useful as the statement that Q is the library's notion with the constant fixed: mark it as that sanity check, not as a theorem of the layer.

## C04 — The route of 4.3 applies a theorem about global minimality to a ring where the hypothesis is not the one at hand

The route (README line 350) applies Tau Ceti `WeierstrassCurve.IsGlobalMinimal.dvd_six_of_pow_dvd` "over the Dedekind domain R". Its hypothesis `IsGlobalMinimal R W'` is, by definition (`TauCeti/AlgebraicGeometry/EllipticCurve/GlobalMinimalModel.lean`), minimality over `Localization.AtPrime v.asIdeal` for each height-one prime v of R, whereas 4.3 assumes minimality over R itself. For a discrete valuation ring the two agree, since R is its own localisation at the maximal ideal, but that transfer is a step nobody states. Either add the words "minimality over R passes to the localisation of R at its maximal ideal, which is R", or make the direct route of the same paragraph (the short equation with discriminant of valuation m + 12s − 12t) the route; I checked that it proves the claim as stated, including β = ∞.

## C05 — The manifest says that no line of the source is reused, and three definitions of `Suggested.lean` have the source's bodies

`sources.toml` (version note) says "no identifier or line of it is reused". The identifiers are indeed new. But the body of `AbcBound` is that of the source's predicate at AAC26 statements/AbcInequalityRationals.lean (its lines 21–22 of the worker's text), the body of `AbcBoundOfDegree` that of statements/AbcInequalityFields.lean (lines 49–51), and `logRadical` the sum of lines 23–25 there, each up to the renamed identifiers and the universe. The mathematics forces this form (and `AbcBound` is equally the body of Tau Ceti's `abcConjecture_iff_nat`), so nothing needs to change in the Lean file; the sentence of the manifest should say what is true: "no identifier is reused; the predicates Q and S and the radical have the form of the source's statements".

## C06 — The Tamagawa bounds and the reduction from S to P are statable at the pins, and the README does not say whether they are headline theorems

The README's list of headline theorems has four items, and `Suggested.lean` states the statable part of each, so by that list nothing is missing. Two further results are statable now and are stated by the source beside the headline ones: 10.2(b) and 10.4 (Tau Ceti has `WeierstrassCurve.tamagawaProduct`; the source's statement over ℚ in statements/SzpiroConjectureSharp.lean, lines 246–251, lists the Tamagawa bound with the size bound and the Faltings height), and the reduction of 3.3. If the author counts the Tamagawa bound among the roadmap's end results, it would be stated in `Suggested.lean`; if not, the sentence on formal statements in the Conventions (line 40) would say that Layers 3 and 10.2–10.4 are targets of the README only.

## N01 — One library name used in a route is missing from the list of supplier contracts

`WeierstrassCurve.pow_dvd_absNorm_algorithmicConductor_iff` (9.2, line 774; it is in `TauCeti/AlgebraicGeometry/EllipticCurve/TateAlgorithm/Reduction/Conductor.lean`) is not listed under "From Tau Ceti"; add it to the Conductor line.

## Verified sound

Counts: 13 declarations read (all), 34 README sections read (all), 1 addition (unit and Lean) read; 17 of the 45 cited source files opened and compared at their locators; 102 Check items read and every numerical value in them recomputed; 17 cross-roadmap citations checked (table below); the 91 library names of the supplier contracts found at the pins, in the files named.

Dependency check (output): `depcheck: 39 roadmaps, 126 edges, 0 problem(s)`. No UPWARD or CYCLE line. TameSzpiro is an open pull request that adds a new roadmap; the other suppliers are on main.

Elaborated signatures: the thirteen elaborated types were compared with the README statements one by one; no binder is lost (`tameExponent`, `tameConductor` and `logTameConductor` take no ellipticity instance by design, as 4.1 says; `logMinimalDiscriminant` carries `[W.IsElliptic]` because `minimalDiscriminantIdeal` needs it). Nothing changed.

Duplication: no declaration of `Suggested.lean` is in the pinned Mathlib or Tau Ceti (searched by object: archimedean part of the height, radical of an element, tame conductor, covolume of the period lattice against c₄ and c₆, upper bound for the algorithmic Ogg exponent). The lower half of 9.2 is close to Tau Ceti's two divisibility criteria, which the README names; the upper half and the product form are new. Ownership against open pull requests was checked for the 41 sibling checkouts and, through the roadmaps tool, for TameSzpiro and TruncatedCountingAndTheAbcConjecture (C02).

Policy: only the package folder and the addition change; no pull-request number, no process narrative, no `lemma`, no `set_option`, no sorry'd data, no machine path; every section has a locator. Padding: none (nine definitions, each used by a stated theorem; four theorems, none following in one tactic).

Supplier addition: §1.7 follows the last unit 1.6 of Layer 1, in the form of that unit, with the next free id (the supplier mentions "1.7" only after another roadmap's name). It is general (every elliptic W over ℂ), not in the supplier, Mathlib or Tau Ceti, and carries no record line and no source line; its statement follows from 1.1 and the cited declarations (see C01). Its Checks: F_W of 11a1 is 4z³ − 4z² − 40z − 79 (b₂ = −4, b₄ = −20, b₆ = −79); discriminant of F_W is 16Δ; scaling |u|⁶·|u|⁻⁴ = |u|²; a crude numerical integration of 2∫|4z³ − 4z|⁻¹ gave 6.80 against ϖ² = 6.8752.

### Citations of other roadmaps

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DiophantineApproximationAndTranscendence §0.2 | yes | yes | invariance of the absolute height under field embeddings |
| 4.1 | EllipticCurves §4.1 | yes | yes | Mathlib's reduction predicates on `W.minimal R` |
| 4.1(c) | EllipticCurves §4.4 | yes | yes | exponent v(Δ) − m + 1, perfect residue field |
| 5.1 | EllipticCurves Layer 4.5a | yes | yes | minimal discriminant ideal, `IsGlobalMinimal` |
| 7.1 | EllipticCurvePeriodsAndModularParametrizations §1.7 | yes (the addition) | yes | integrability and covol = 2∫ |
| 7.2 | EllipticCurvePeriodsAndModularParametrizations §5.2 | yes | yes | formula for every elliptic W, invariant under changes |
| 7.2 | ArakelovGeometryAndAbelianHeights §3.1 | yes | yes | Faltings normalisation |
| 8.2 | EllipticCurves Layer 8 | yes | yes | minimal pair |
| 8.3 | EllipticCurves Layers 4.5a, 4.5b | yes | yes | global minimality over ℤ |
| 9.1 | EllipticCurves §4.4 | yes | yes | |
| 9.1 | TameSzpiro §1.2 | yes (open head fc4ccf4) | yes | d = d_s and d_s + 1 − m_s = 2, R not assumed complete |
| 9.2 | EllipticCurves §4.4, Layer 8 | yes | yes | |
| 9.2 | TameSzpiro §1.2 | yes | yes | |
| 10.1 | EllipticCurvePeriodsAndModularParametrizations §§1.7, 2.6, 5.1 | yes | yes | Néron lattice = period lattice of a globally minimal equation; h = −½ log covol |
| 10.2 | EllipticCurves §4.2 | yes | yes | E₀ |
| 10.2 | EllipticCurves §4.4 | yes | yes | c_p as the index |
| 10.3 | AnalyticNumberTheoryPartI §3.1c | yes | yes | τ(n) ≤ D^B n^ε with D = 2k, B = 2^k, ε = 1/k; both hypotheses checked |

### Declarations of `Suggested.lean`

| declaration | context | instances tried, values | result |
|---|---|---|---|
| `archimedeanHeight` | F number field | 1 + i in ℚ(i): (2·log √2)/2 = ½ log 2; integer m: log abs m | is h_∞ of 1.1 |
| `logRadical` | F number field | 1/9 in ℚ: log 6; −1 in ℚ(i): ½ log 2; x = 0: junk 0 | is rad_F of 1.3; same sum as AAC26 |
| `AbcBound` | ε, K real | 1 + 1 = 2: K ≥ 2^(−ε); ε = 0 fails (a = 1, b = 3^(2^n) − 1) | is Q; body of `abcConjecture_iff_nat` |
| `AbcBoundOfDegree` | d natural, one universe | d = 1: equals Q(ε, e^C); d = 0: vacuous | is S |
| `tameExponent` | DVR R, K = Frac R | 11a1 at 11: 1; at 2: 0; y² = x³ − x at 2: 2 | 0, 1, 2 by Mathlib's predicates on `W.minimal R` |
| `tameConductor` | Dedekind O | 11a1: (11); y² = x³ − x: (4) | is 𝔣(W) |
| `logMinimalDiscriminant` | F, W elliptic | 11a1: 5 log 11 | is δ |
| `logTameConductor` | F | 11a1: log 11 | is φ |
| `szpiro_of_abcBoundOfDegree` | d, m natural, C ≥ 0 | ε = 1/(36m + 41): 6(1 + ε)/(1 − 5ε) = 6 + 1/(m + 1), 6/(1 − 5ε) ≤ 41/6; 11a1, m = 0: 18.62 ≤ 72.79 + 7C | true by 6.1–6.2; casts of m and d to ℝ correct |
| `covolume_periodLattice_ge` | W elliptic over ℂ | y² = x³ − x: 0.1443 ≤ 6.8752; 11a1: 0.0368 ≤ 1.8515; scaling by u: both sides × abs(u)² | true by 7.1 (2π/5 ≥ 1) |
| `tameDivisor` | x, k integers | (496, −1728·11⁵): 132; (48, 64): 4; k = 0: 1 | is T(x, k) |
| `tameDivisor_dvd_conductor_and_conductor_dvd_mul` | E over ℚ globally minimal, W₀ integral | 11a1: 11 ∣ 11 ∣ 19008; y² = x³ − x: 4 ∣ 32 ∣ 6912; y² = x³ − 2x: 4 ∣ 256 ∣ 6912, f₂ = 8 attained | true by 9.2 |
| `modifiedSzpiro_of_abcBound` | 0 < ε < 1/5, K ≥ 1 | y² = x³ − x: 110592 against 6¹²·(K·1152^(1+ε))^(6/(1−5ε)) ≥ 6¹² | true by 8.3(a) and 9.2 |

### README statements

| statement | instances tried and values | result |
|---|---|---|
| 1.1 | 3/2: log 2 + log(3/2) = log 3; 1 + i: ½ log 2 + 0 | holds |
| 1.2 | ℚ(i), m = 2: 2 log 2; ℚ(√2), m = 6: 2 log 2 + log 9 = 2 log 6; y = 1/2: 0 | holds |
| 1.3 | (b) Σ_(v∣2) log N(v) ≤ d log 2; (c) 1/9: rad(72) = 6 | holds |
| 2.1 | T₂(3) = 256, T₃(0) = 4; d = 1, n = 0: M₁ = M₂ = 24^160·4; d = 0: M₂ ≤ M₁² ≤ 2^M₁ | holds; constants match AAC26 |
| 2.2 | 12 − 3 = 9: reduced 4 = 1 + 3; all signs of (a, b) | holds, for all real ε, K |
| 2.3 | (b) x = −1; (c) (1 + ε)D_F/d ≤ A·D_F; (e) both directions over ℚ | holds |
| 3.1 | X² + 1 at 2: log 5; X(X − 1): N_f = rad_F both ways; deg ≤ 1; X² at 2^k | holds |
| 3.2 | q₁(1,1) = 3, q₂ = 108, q₄ = 4, q₆ = 4; e = 0: n + 1; all fifteen formulas and both recursions against AAC26 | holds; match |
| 3.3 | B = d_F + C′ admissible since C′ ≥ 0; X³ − 2: 2 − 1/(n+1) | reduction holds; one-field statement is the source's (opened) |
| 4.1 | 11a1: c₄³ − c₆² = −278296128 = 1728·(−161051); (b) m = 1 excludes additive: residue characteristic 3 gives v(Δ) ∈ {0} ∪ [2, ∞), characteristic 2 gives ≥ 4; 27·1728 = 6⁶ | holds |
| 4.2 | at 2: (12, 6, 6); at 3: (0, 0, 3); at 11: (0, 0, 5) | holds |
| 4.3 | short model has v(Δ) = m + 12s − 12t; y² = x³ − 625x: t = 1 > 0 | holds |
| 4.4 | f = 2: t ≥ 2s + 1; f = 0, s ≥ 1: γ > 24s − 6 against γ ≤ 6s; at 2: 7 ≤ 11; [1, −1, 1, 0, 0] at 2: c₄ = −15, c₆ = −297, Δ = −53 | holds |
| 4.5 | at 2: 6 ≤ 6, 12 ≤ 12; at 3: 0 ≤ 0 | holds |
| 4.6 | y² = x³ + 5⁵: 10 = 10; v(432) ≤ 4s, v(64) ≤ 6s | holds |
| 5.1 | 11a1: n = log 122023936 = 18.6197; y² = x³ − x: (6 log 2, log 4), conductors 4 ∣ 32 | holds |
| 5.2 | 11a1: 19.61 ≤ 25.68; y² = x³ + 5⁵: 22.16 ≤ 55.51 | holds |
| 5.3 | 11a1: h(x) = log 4348377 = 15.285, H = 19.44 ≥ 18.62; h_fin(j) = δ | holds |
| 6.1 | 7.5136 < 8; 4.826 ≤ 7.307; 2.95 ≤ 10.50 | holds |
| 6.2, 6.3, 6.4 | 7C + 56, 7(A + 8), index 36m + 40; AAC26 has 7C + 56 for max(δ, h(j) − log 1728) and 72, 12 in its statement forms | hold |
| 7.1 | modulus ≤ (4 + 1/12 + 1/216)R³ ≤ 5R³ | holds |
| 7.2 | S_σ/abs(σΔ) = max(abs j, abs(j − 1728)); 11a1: −3.70 ≤ 26.07 | holds; matches the supplier's §5.2 with the sum over embeddings |
| 7.3 | ε = 1/(3m + 8): (m + 3)/(2m + 2), (3m + 8)/(6m + 6) ≤ 4/3; 12 + 0.6213 < 13 | holds |
| 8.1 | prime by prime; T(x, 1728) ∈ {6, 12, 18, 36} | holds |
| 8.2 | (496, 20008): 327490944·4 = 1309963776; (80, 704): 450560 ∤ 225280; x = 0: M ≤ T⁵ | holds |
| 8.3 | u = 2 for y² = x³ − x: 4096·27 = 110592; T(x, x³ − y²) ∣ 36·T(W) | holds |
| 9.1 | y² = x³ − 2x: III, 3 ≤ 9 ≤ 9; II* at 5: 10; AAC26 bounds at 2 and 3 are comp + 1 + 6 and comp + 1 + 3 for every symbol | holds; stopping conditions compared symbol by symbol with Tau Ceti's, equal outside I_n |
| 9.2 | 11, 32, 256 | holds |
| 10.1 | ε = 1/(n + 6): exponents 6(n + 6)/(n + 1) and 6 + 36/(n + 1); K_(n+5) = T₃(12n + 150) | holds; matches AAC26 |
| 10.2 | max(1, n) at I_n, ≤ ord Δ − 1 otherwise; 5 ≤ 6, 2 ≤ 7 | holds |
| 10.3 | p ≤ 2^k: a + 1 ≤ 2k·p^(a/k); k = 2, n = 720: 30 ≤ 6869 | holds |
| 10.4 | k = 12: 24^4096·B | holds |

## Not verifiable

- The proofs inside AAC26 (the induction behind the one-field statement of 3.3, the case analysis behind 9.1 at p = 2 and 3): the statements were read at the files the README cites and agree with the README; the proofs themselves were not checked, and the README takes these two results on the source's authority, as its Conventions say.
- The locators into the 28 source files not opened (the P5 and P10 files under MinimalDiscriminants other than TwoCubic, among others): the files exist at the cited paths; their contents were not compared.
- The numerical values 1.8515 (covolume of 11a1) and c₂ = 2 for y² = x³ − x: consistent with the supplier's own checks (EllipticCurvePeriodsAndModularParametrizations §5.1 gives 1.8515436 and −0.3080098) and with the product of the periods I computed, not recomputed from an integral.
- TameSzpiro was read at the head of its open pull request through the roadmaps tool; it is not on main.
- No Lean was run in this pass; elaboration rests on the worker's elaborated signatures.

## Source issues

- none

## For the human reviewers

- **Licence.** `AbcBound`, `AbcBoundOfDegree` and `logRadical` in `packages/ExplicitConsequencesOfAbc/Suggested.lean` have, up to renamed identifiers, the bodies of AAC26 statements/AbcInequalityRationals.lean and AbcInequalityFields.lean (repository AndrewVSutherland/alpoge-anon-claude, Apache-2.0).
- **Licence.** README 3.2 gives fifteen constant formulas and two recursions that are those of AAC26 further/statements/BuchiProblem.lean (its lines 29–86), rewritten in the roadmap's notation q₁–q₁₅.
- **Scope.** The constants 7C + 56 (for h(j), n(W)), 7(A + 8), (4/3)C + 13 and the statements on Tau Ceti's conductor and period lattice are the roadmap's variants; AAC26 has 72, 12, 15 and its own definitions.
- **Scope.** Sections 9.1 and 9.2 at p ≥ 5 rest on TameSzpiro §1.2, a roadmap that is an open pull request of another author and not yet on main.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5fcb0dc4479c8ca107c9259efb54ad03c8a085f5", "job": "RT-ExplicitConsequencesOfAbc~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
