# PKG-ExplicitConsequencesOfAbc

The accepted design is expanded into the package without re-planning: 10 layers, 34 targets. The plan's one gap, `covolume-area-integral`, becomes a supplier addition to EllipticCurvePeriodsAndModularParametrizations Layer 1 (a new §1.7). The package consists of:

- `README.md`, with every target, Check and worked example of the design;
- `Suggested.lean`, which states four of the seven headline results, as 4 theorems with `sorry`, and 9 definitions;
- `metadata.toml` (`topic = "math.NT"`);
- `sources.toml` (AAC26 only; four phrases reworded, listed under "Other edits");
- `additions.json`, with one record, and its unit `additions/covolume-area-integral.md` with the declaration file `additions/covolume-area-integral.lean`.

`design/plan.json` is unchanged.

Results:

- Elaboration gives exactly 4 `sorry` warnings and no other message.
- The dependency check reports 0 problems.
- The full gate was run on a scratch copy of the three roadmap files. Every check passes except `git`, which fails only because the scratch copy is not a git repository.
- The worker's own additions check (`package_problems`) reports 0 problems.

No fetched or read text asked for any action. There is nothing suspicious to quote.

## Headline theorems

| headline | README | status | Lean name |
| --- | --- | --- | --- |
| Szpiro over a number field of degree d: under S(d, 1/(36m + 41), C) with C ≥ 0, each of δ(W), h(j) and n(W) is at most (6 + 1/(m+1))·(φ(W) + d_F) + 7C + 56 | 6.2 | stated | `szpiro_of_abcBoundOfDegree` |
| Lower bound for the covolume of the period lattice: covol ≥ max(abs(c₄)³, abs(c₆)²)^(−1/6) | 7.1 | stated | `covolume_periodLattice_ge` |
| Faltings height against n(W): 12·h_Fal(E/F) ≤ n(W) + log 1729 over every number field | 7.2 | not statable at the pins | none |
| Faltings height of slope 1/2 + 1/(m+1): under S(d, 1/(3m + 8), C), h_Fal(E/F) ≤ (1/2 + 1/(m+1))·(φ(W) + d_F) + (4/3)·C + 13, and the form under N | 7.3 | not statable at the pins | none |
| Tame divisor and algorithmic conductor over ℚ: T(W) ∣ N(W) ∣ 1728·T(W) for a globally minimal equation | 9.2 | stated | `tameDivisor_dvd_conductor_and_conductor_dvd_mul` |
| Modified Szpiro with the conductor under Q(ε, K): max(abs(c₄)³, c₆², 1728·abs(Δ)) ≤ B(ε, K, N(W))¹² | 10.1(a) | stated | `modifiedSzpiro_of_abcBound` |
| Faltings height under Q(ε, K): h_Fal(E/ℚ) ≤ log B(ε, K, T(W)) ≤ log B(ε, K, N(W)) | 10.1(b) | not statable at the pins | none |

**What 7.2, 7.3 and 10.1(b) lack.** Neither Mathlib nor Tau Ceti has the Faltings height of an elliptic curve (or of an abelian variety) at the pins. There is no metrized Hodge line and no Arakelov degree to define it from. It is planned in ArakelovGeometryAndAbelianHeights §3.1 and, for elliptic curves, in EllipticCurvePeriodsAndModularParametrizations §§5.1–5.2. A height defined in the Lean file by the lattice formula −(1/2)·log covol would make 10.1(b) a restatement of 7.1 and 8.3. It would also give a statement that the planned Faltings height has to be matched against later, so it is not put in its place. The analytic input of all three, the covolume bound 7.1, is stated. The README says this in the Conventions item "Formal statements" and in the "In Lean:" sentence of 10.1.

The Lean file also states the definitions these theorems need:

- the archimedean part of the height and the radical of an element (1.1, 1.3);
- the predicates Q and S (2.2, 2.3);
- the tame exponent and tame conductor (4.1, 5.1);
- δ(W) and φ(W) (5.1);
- T(x, k) (8.1).

## What the README could not support

- **3.3, the one-field statement.** Its proof is the source's induction on the number of non-rational roots of f. The README states it and gives the reduction from S in full, but does not outline that induction, and says so. This is as in the accepted design.
- **9.1 at p = 2 and p = 3.** The upper bound ord_p Δ ≤ componentCount(s) + 1 + ord_p 1728 over ℤ₂ and ℤ₃ is the source's case analysis by symbol, on ℤ_p/p^k. The README states it and does not outline that analysis. This package adds a pointer to a second route, through the Artin conductor of NeronModelsAndSemistableAbelianVarieties §§5.3b, 5.3e, 5.3g (see "Duplication removals"). That route rests on Saito's conductor–discriminant theorem and is not the route taken.
- **7.2, 7.3, 10.1(b)** have no formal statement, as above.
- **Over a general discrete valuation ring of residue characteristic 2 or 3**, the bound f ≤ 2 + v(1728) for the algorithmic exponent is not stated. This is as in the design's Scope.
- The 30 targets without a Lean declaration, their Checks and the worked examples are not restated in Lean, which is the rule for `Suggested.lean`.

## Notions moved down from later roadmaps

None. The one notion the plan needed from elsewhere, the covolume as an area integral, is not moved down. It is realised as an addition to its owner, EllipticCurvePeriodsAndModularParametrizations, under "Supplier additions".

## Duplication removals

No target is removed. The sweep covered:

- Mathlib and Tau Ceti at the pins, by name and by file;
- the roadmaps on main;
- the heads of the open roadmap pull requests, with `roadmaps grep` and the overlap index of 339 open pull requests.

| notion of this roadmap | searched for | found | action |
| --- | --- | --- | --- |
| archimedean part h_∞ and radical rad_F of an element of a number field | Mathlib `NumberField.logHeight₁_eq`, Tau Ceti height files; roadmaps "archimedean part", "radical" on number fields | Mathlib has the full height (`NumberField.absLogHeight₁`) and its place-sum formula, not the two parts; no roadmap defines either | kept (1.1, 1.3) |
| abc over number fields of fixed degree (S) | roadmaps "abc" with number field, degree | TruncatedCountingAndTheAbcConjecture (#5542) says abc over number fields is not stated there | kept (2.3) |
| tame conductor of an elliptic curve | roadmaps "tame conductor" | only the tame conductor of Galois representations and Hecke characters, another object; Scope says so | kept (4.1, 5.1) |
| exponent exactly 2 at additive reduction when 2, 3 are units | TameSzpiro §1.2 (#5539) | owned there | already cited, not restated (the design's second round) |
| 4.3, a minimal model is not divisible | Tau Ceti `WeierstrassCurve.IsGlobalMinimal.dvd_six_of_pow_dvd` | the Tau Ceti lemma is the divisibility form | kept as its valuation-form corollary; the route cites the lemma |
| Szpiro-type bounds over number fields | roadmaps "Szpiro" | EllipticCurves Layer 8 has the qualitative statements over ℚ only | kept (Layer 6) |
| lower bound for the covolume of the period lattice | Tau Ceti Period/Lattice files; roadmaps "covolume" | Tau Ceti has `WeierstrassCurve.covolume_variableChange_periodLattice` only; no roadmap states a lower bound | kept (7.1) |
| T(x, k) and its comparison with the conductor | Tau Ceti `algorithmicConductor` lemmas | Tau Ceti has `IsGlobalMinimal.dvd_absNorm_algorithmicConductor_iff` and `IsGlobalMinimal.sq_dvd_absNorm_algorithmicConductor_iff` (the lower divisibility in two pieces), cited in 9.2's route; nothing has the upper divisibility | kept (9.2), with the Tau Ceti lemmas cited |
| conductor exponent at 2 and 3 (f₂ ≤ 8, f₃ ≤ 5; Brumer–Kramer) | roadmaps "Brumer", "f_2 ≤ 8", "2⁸" | NeronModelsAndSemistableAbelianVarieties §5.3g states f(E) ≤ 2 + 6v(2) over finite extensions of ℚ₂, f(E) ≤ 2 + 3v(3) over finite extensions of ℚ₃, and N_E ∣ 2⁸·3⁵·∏ p² over ℚ, for the Artin conductor f(E); its §§5.3b, 5.3e give Ogg's formula with m the symbol's component count | kept (9.1, 9.2): their statements are about Tau Ceti's algorithmic exponent and conductor. They are proved without Saito's theorem. The Scope bullet that called the algorithmic–Artin identification "a separate project" now names NeronModels §§5.3b, 5.3e, 5.3g as the owner of the Artin form, and 9.1's route names that second route |
| divisor bound d(n) ≤ … with explicit constant | Tau Ceti `ArithmeticFunction.exists_pos_card_divisors_le_rpow`, `Nat.card_divisors_le_two_mul_sqrt`; AnalyticNumberTheoryPartI §3.1c | Tau Ceti: a non-explicit constant and the √n bound; ANT PartI §3.1c: the local-factor bound | 10.3 derives its explicit constant from ANT PartI §3.1c, as designed; the Check cites `Nat.card_divisors_le_two_mul_sqrt` |
| Tamagawa bounds c_p ≤ max(1, ord_p Δ), tam ≤ d(abs(Δ)) | Tau Ceti Tamagawa files; roadmaps "Tamagawa" | Tau Ceti has the index bound by the component count, no bound in Δ; no roadmap states either | kept (10.2) |

The ownership of the sections themselves is as in the design. The only change is the NeronModels sentence, made in "Scope and ownership" (the bullet "The Artin conductor exponent f(E) …") and in 9.1's route. The supplier contracts do not change, because NeronModels is not used.

## Supplier additions

| slug | supplier | where | id | Lean |
| --- | --- | --- | --- | --- |
| `covolume-area-integral` | EllipticCurvePeriodsAndModularParametrizations | Layer 1, after 1.6 | 1.7 | `TauCetiRoadmap.EllipticCurvePeriodsAndModularParametrizations.covolume_periodLattice_eq_two_mul_integral` |

```
{"additions": [{"slug": "covolume-area-integral", "supplier": "EllipticCurvePeriodsAndModularParametrizations", "layer": "Layer 1: the period lattice of a complex Weierstrass equation", "id": "1.7", "title": "The covolume as an area integral"}]}
```

- **The unit.** The unit `### 1.7 The covolume as an area integral` states the following for an elliptic W over ℂ:
  - abs(F_W)⁻¹ is Lebesgue integrable on ℂ, with F_W(z) = 4z³ + b₂z² + 2b₄z + b₆;
  - covol(periodLattice W) = 2·∫_ℂ abs(F_W)⁻¹ dλ.
- **Its route.** X = ℘ − b₂/12 satisfies F_W(X) = ℘′². X is two-to-one from a fundamental parallelogram off the 2-torsion onto ℂ off the three roots. The two halves exchanged by z ↦ −z each give one change of variables. Integrability is O(1/distance) near each simple root and O(abs(z)⁻³) at infinity.
- **Its *Needs:*.**
  - the supplier's 1.1 and 1.3;
  - Mathlib `PeriodPair.derivWeierstrassP_sq`, `ZLattice.covolume`, `MeasureTheory.lintegral_image_eq_lintegral_abs_det_fderiv_mul`;
  - Tau Ceti `PeriodPair.weierstrassPoint_surjective`.
- **Its four Checks** are in the adversarial table.
- **The Lean signature.**
  - It was elaborated appended to a scratch copy of the supplier's `Suggested.lean`, giving 38 `sorry` warnings against 37 and no error. `#check` gave the stated type.
  - Its declaration line is 112 characters long, because the unit format requires the fully qualified name and forbids `namespace`. The gate's `lean-lines` check limits the file's line count, not line width.
- **The README.** It cites the section as "EllipticCurvePeriodsAndModularParametrizations §1.7" in 7.1, 10.1, the Layer 7 Dependencies and the supplier contracts. It names no `gap:` slug and does not say what a supplier "must provide". It lists §1.7 under "Stated elsewhere and used here" in Scope and ownership.
- **Not carried by the unit.** The package format adds a unit and its declarations only. The supplier's own Downstream consumers list does not gain a line for this roadmap through it.

`package_problems` reports 0 problems. The supplier's Layer 1 on main ends at §1.6. #5417, the only open pull request that touches that roadmap, leaves Layer 1 unchanged.

## Notes of the accepting review applied

- **C01.** The locator of 4.2 now also names P5/MD/JInvHxdef.lean, for the valuations of x and x − 1, next to the file that defines the shifted valuations and γ.
- **C02.** 6.2's route now says the following:
  - For δ(W) the constant 7C + 56 is the source's. Its computation bounds max(δ(W), h(j) − log 1728), and its statement file rounds the resulting bound for h(j) up to 72, using log 1728 < 8.
  - For h(j) and n(W), 7C + 56 is this roadmap's. It comes from 6.1's bound for n(W) with the constant 8, where the source has 9.
  - I checked this against AAC26 KeyNumberField.lean in the cached extraction: the max-form bound, and the bound log 1728 < 8 in a separate lemma.
- **N01.** "Published" no longer occurs in the package:
  - 6.2 says "which is the bound of the source's statement file";
  - the 6.4 heading is "The constants of the source's statement files, and computability";
  - the 6.2 locator says "the constant of the statement file";
  - in `sources.toml`, the title says "statement files" where it said "published statements", and "state their results without proof" replaces "state the published results without proof".

## Other edits to the design text

- **Summary.** Rewritten to 150–500 words, with no Lean names and no locators. It names the predicates and gives four headline bullets: slope; covolume and Faltings height; modified Szpiro over ℚ; conductor exponents. It names four neighbours: EllipticCurves, EllipticCurvePeriodsAndModularParametrizations, ArakelovGeometryAndAbelianHeights and TameSzpiro. The layer guide moved under `## How to read the build`.
- **Conventions.**
  - The Routes bullet has two exceptions: the one for the area integral is gone, now that §1.7 is a supplier section.
  - A new bullet, "Formal statements", is the paragraph quoted under "Headline theorems".
- **"In Lean:" sentences.** Added at 1.1, 1.3, 2.2, 2.3, 4.1, 5.1, 6.2, 7.1, 8.1, 9.2 and 10.1. 9.2's sentence explains how the two divisibilities give the three cases, through Tau Ceti `WeierstrassCurve.pow_dvd_absNorm_algorithmicConductor_iff`.
- **The gap.** The design's paragraph "A statement placed elsewhere, as an addition" is replaced by citations of EllipticCurvePeriodsAndModularParametrizations §1.7:
  - in 7.1's route and *Needs:*;
  - in 10.1's route and *Needs:*;
  - in the Layer 7 Dependencies;
  - in Scope ("Stated elsewhere and used here");
  - in the contracts.

  In 7.1 the variable of the cubic's shift is renamed from u to w, since u is the scaling of a change of variables.
- **Supplier contracts.**
  - The Jacobian and Uniformization file lines, used only by the area integral, moved to the addition's *Needs:*.
  - New Mathlib lines name the files of `NumberField.InfinitePlace`, `NumberField.InfinitePlace.mult`, `Real.posLog`, `IsDedekindDomain.HeightOneSpectrum.valuation` and `Nat.primeFactors`, which the Lean definitions use.
- **NeronModels.** One Scope bullet and one route sentence in 9.1, as under "Duplication removals".
- **`sources.toml`.** "design README" became "README" (in the locator and the version note), and "the target cites" became "the roadmap cites". The N01 edits are listed above. The version note is 997 characters long, under the 1000 limit.

## Lean design choices

- **`archimedeanHeight`** is (Σ_w mult(w)·log⁺ abs(x)_w)/[F:ℚ] over Mathlib's infinite places. It is the archimedean part of Mathlib's `NumberField.logHeight₁_eq`.
- **`logRadical`** sums log N(𝔭) over the primes 𝔭 at which x or x − 1 is not a unit, divided by [F:ℚ]. It is a `finsum`, and finite because x ≠ 0, 1.
- **`AbcBound ε K`** is Q(ε, K) on coprime positive a, b with a + b = c and `UniqueFactorizationMonoid.radical` on ℕ. Its relation to Tau Ceti `TauCeti.AbcConjecture` is 2.2's route (`TauCeti.abcConjecture_iff_nat`).
- **`AbcBoundOfDegree d ε C`** is S(d, ε, C). It quantifies over number fields `F : Type u` of degree d, so it is universe-polymorphic, and the 6.2 theorem takes it at the universe of F. d_F is `Real.log abs(discr F) / d`.
- **`tameExponent R W`** is 0, 1 or 2 by Mathlib's good and multiplicative reduction of `W.minimal R` over a discrete valuation ring R. It is taken on the minimal model: on W itself, y² = x³ − 625x at 5 would get 2 instead of 0.
- **`tameConductor O W`** is ∏ᶠ v^(tameExponent at v) over the height-one primes of a Dedekind domain O, with the exponent taken over `Localization.AtPrime v.asIdeal`. This mirrors Tau Ceti's `algorithmicConductor`.
- **`logMinimalDiscriminant` and `logTameConductor`** are δ(W) and φ(W): log of the absolute norm of `minimalDiscriminantIdeal` and of the tame conductor, divided by [F:ℚ].
- **`tameDivisor x k`** is ∏ p^(2 if p ∣ x else 1) over the prime factors of abs(k), as a natural number.
- **The 9.2 and 10.1(a) theorems** take E : WeierstrassCurve ℚ with `IsGlobalMinimal ℤ E`. 9.2 reads c₄ and Δ from an integral W₀ with `W₀.baseChange ℚ = E`, the form of the Tau Ceti lemmas it extends. 10.1(a) states B(ε, K, N)¹² written out, so no new constant is defined.
- **The 7.1 theorem** is stated for Tau Ceti's `WeierstrassCurve.periodLattice` with Mathlib's `ZLattice.covolume` for the Lebesgue measure. The supplier's §1.1 lattice has the same characterisation (g₂ = c₄/12, g₃ = c₆/216).
- **Constants.** m and d are cast to ℝ before division, so 1/(36m + 41) and 1/(m + 1) are real.
- **The file.**
  - It opens with `module`, and every declaration has a docstring.
  - There is no `set_option`, no `lemma`, no `letI`, no `.choose` and no sorry'd data.
  - No line is longer than 100 characters.
  - Its imports were checked with `#min_imports` on a draft.

## The `#check @name` comparison

All 13 declarations were checked with `#check @name` in a scratch file importing the package file. No binder is dropped or turned implicit in a way that changes the statement:

- 6.2 keeps `hC`, the degree hypothesis and `[W.IsElliptic]`;
- 9.2 keeps `IsGlobalMinimal ℤ E` and `W₀⁄ℚ = E`;
- 10.1(a) keeps `0 < ε`, `ε < 1/5`, `1 ≤ K` and `AbcBound ε K`.

The casts are as intended:

- `AbcBoundOfDegree d (1 / (36 * ↑m + 41)) C`, real;
- `(6 + 1 / (↑m + 1))`, real;
- `Real.log abs(↑(discr F)) / ↑d`, real;
- in 10.1(a), the left side is the cast of a rational maximum, and the right side has the real exponent `6 / (1 - 5 * ε)`.

Each type agrees with the README's statement of its section.

## Elaboration outcome

`lake env lean <absolute path of Suggested.lean>`, run from the content checkout: exit 0. The output, verbatim, with the path prefix up to the package folder cut:

```
Suggested.lean:122:8: warning: declaration uses `sorry`
Suggested.lean:139:8: warning: declaration uses `sorry`
Suggested.lean:158:8: warning: declaration uses `sorry`
Suggested.lean:170:8: warning: declaration uses `sorry`
```

There are exactly 4 `sorry` warnings, one per theorem, and no other message. The module `TauCeti.Analysis.SpecialFunctions.Elliptic.Period.Lattice` had no olean in the content checkout. It was built first with `lake build TauCeti.Analysis.SpecialFunctions.Elliptic.Period.Lattice` (exit 0).

## Dependency check and gate

`tauceti-roadmap … gate --depcheck <README> --name ExplicitConsequencesOfAbc --order merge-order/ORDER.txt --movable --content <content>`:

```
depcheck: 39 roadmaps, 129 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line, and nothing is moved. None of the roadmaps the brief forbids is cited. In the merge order this roadmap is line 157. Its suppliers in the order come earlier:

- AnalyticNumberTheoryPartI, line 57;
- NeronModelsAndSemistableAbelianVarieties, line 77 (named, not used);
- ArakelovGeometryAndAbelianHeights, line 156.

EllipticCurves, EllipticCurvePeriodsAndModularParametrizations and DiophantineApproximationAndTranscendence are on main and not in the order. TameSzpiro is an open pull request (#5539) and not in the order. It is the only supplier that is only in an open pull request, and the gate does not flag such suppliers, so it is listed here by hand.

The full gate, run on a scratch tree holding `README.md`, `Suggested.lean` and `metadata.toml`:

```
gate ExplicitConsequencesOfAbc: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  git: git status --short: fatal: not a git repository (or any of the parent directories): .git
```

`git=1` comes only from the scratch copy. All 99 backticked names of the README resolve, in Mathlib or Tau Ceti at the pins or in `Suggested.lean`.

## Adversarial pass

The pass tried the formal statements, the definitions, the addition and the changed prose. The values of the design reviews' passes, which covered every target, stand. ✓ means that the statement holds, or that the hypothesis named excludes the failing instance.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 6.2, `szpiro_of_abcBoundOfDegree`, slope | m = 0, 1 | ε = 1/41: 6(1 + ε)/(1 − 5ε) = (252/41)/(36/41) = 7 = 6 + 1/1; ε = 1/77: (468/77)/(72/77) = 6.5 = 6 + 1/2; 6/(1 − 5ε) = (36m + 41)/(6m + 6) = 41/6, 77/12 ≤ 7 | ✓ | none |
| 6.2, the constant 56 | the two cases of 6.1 | (log 2)/2 + 4 log 6 = 0.3466 + 7.1670 = 7.5136 < 8; in the case c₄c₆ = 0, 4.826 ≤ 7.307 | ✓ | none |
| 6.2, 11a1 over ℚ, d = 1, m = 0 | [0, −1, 1, −10, −20] | Δ = −11⁵, δ = 11.99; j = −496³/11⁵, h(j) = log 496³ = 18.62; right side 7·log 11 + 56 + 7C = 72.79 + 7C | ✓ | none |
| 6.2, C02 attribution | AAC26 KeyNumberField.lean | max(δ, h(j) − log 1728) ≤ (6 + 1/(m+1))(φ + d_F) + 7C + 56; log 1728 = 7.455 < 8; 56 + 8 ≤ 72 | ✓ the source's 56 is for δ | 6.2 route (C02) |
| 7.1, `covolume_periodLattice_ge` | y² = x³ − x; 11a1 over ℂ | c₄ = 48, c₆ = 0: 48^(−1/2) = 0.1443 ≤ 6.875; c₄ = 496, c₆ = 20008: (20008²)^(−1/6) = 0.0368 ≤ 1.8515 | ✓ | none |
| 7.1, homogeneity | W ↦ C•W with scaling u | c₄ ↦ u⁻⁴c₄, c₆ ↦ u⁻⁶c₆: left side times abs(u)²; the lattice is uΛ, covolume times abs(u)² | ✓ consistent | none |
| 7.1 route, the shift | F_W(x − b₂/12) | = 4x³ − (c₄/12)x − c₆/216 = 4x³ − g₂x − g₃ (expanded with b₂² − 24b₄ = c₄ and −b₂³ + 36b₂b₄ − 216b₆ = c₆) | ✓ | none |
| 7.1 route, constants | the bounds used | 4 + 1/12 + 1/216 = 4.088 ≤ 5; 2π/5 = 1.257 ≥ 1 | ✓ | none |
| §1.7 addition, factor 2 | y² = x³ − x (g₂ = 4, g₃ = 0) | midpoint quadrature of 2∫ abs(4z³ − 4z)⁻¹ dλ: 6.8695; covol = ϖ² = 6.8752; one sheet would give half | ✓ | none |
| §1.7 addition, second curve | 11a1, F = 4z³ − 4z² − 40z − 79 | quadrature 1.8509; covol 1.8515 | ✓ | none |
| §1.7 addition, normalisation | the cubic without the factor 4 | the integral is multiplied by 4: the lattice of dx/y, not of the invariant differential; the Check says so | ✓ | none |
| §1.7 addition, scaling | F_W(u²z + r) | = u⁶·F_(C•W)(z): the right side scales by abs(u)², as the covolume does | ✓ | none |
| 9.2, `tameDivisor_dvd_conductor_and_conductor_dvd_mul` | 11a1; y² = x³ − x; y² = x³ − 2x | 11 ∣ 11 ∣ 19008; c₄ = 48, Δ = 64: T = 4, N = 32, 4 ∣ 32 ∣ 6912; c₄ = 96, Δ = 512: T = 4, N = 256 ∣ 6912 = 2⁸·27, attained at 2 | ✓ | none |
| 9.2, the hypothesis on W₀ | W₀ = the u = 3 scaling of y² = x³ − x | its c₄ and Δ carry 3⁴ and 3¹², T = 36 ∤ 32; but its base change is C•E ≠ E, so `W₀⁄ℚ = E` excludes it | ✓ excluded | none |
| 9.1, the NeronModels comparison | Artin bounds at ℚ₂, ℚ₃ | 2 + 6v(2) = 8 = 2 + ord₂ 1728; 2 + 3v(3) = 5 = 2 + ord₃ 1728; y² = x³ − 2x has f₂ = 8 under both | ✓ agree | 9.1 route sentence, Scope bullet |
| 10.1(a), `modifiedSzpiro_of_abcBound` | y² = x³ − x | left side max(48³, 0, 1728·64) = 110592; right side ≥ 6¹²·(36·32)⁶ ≈ 5.1·10²⁷ | ✓ | none |
| 10.1(a), exponent | ε = 1/(n + 6) | 6(1 + ε)/(1 − 5ε) = 6(n + 7)/(n + 1) = 6 + 36/(n + 1); n = 0: 42 | ✓ | none |
| 10.1(a), `hε` needed | ε = 1/5; y² = x³ + 100 (globally minimal: v(Δ) = 8, 3, 4 at 2, 3, 5; c₆ = −86400) | 6/(1 − 5ε) = 6/0 = 0 in Lean, so the right side is 6¹² ≈ 2.18·10⁹, while the left side is at least 86400² ≈ 7.5·10⁹: were Q(1/5, K) true, the statement without `hε` would fail | ✓ excluded by ε < 1/5 | none |
| `archimedeanHeight` | x = 1 + i in ℚ(i) | one complex place, mult 2: (2·log √2)/2 = (1/2) log 2; without mult, (1/4) log 2 | ✓ mult needed | none |
| `logRadical` | x = 1/9 in ℚ | 3 from x, 2 from x − 1 = −8/9: log 6; ignoring x − 1 gives log 3 | ✓ | none |
| `tameExponent` | y² = x³ − 625x at 5 | Δ = 2⁶·5¹², c₄ = 48·5⁴: not minimal; the minimal model y² = x³ − x has good reduction at 5: 0; on W itself, 2 | ✓ on `W.minimal R` | none |
| `tameDivisor` | (496, −1728·11⁵); x = 0; x = 1 | 2 ∣ 496: 4; 3 ∤ 496: 3; 11 ∤ 496: 11; T = 132; T(0, k) = rad(k)²; T(1, k) = rad(k) | ✓ | none |
| 4.1(b), f ≤ m (route redone) | m = 1 in residue characteristics ≥ 5, 3, 2 | valuations of the terms ≥ 4, 6, 4, 5 exclude additive reduction | ✓ | none |
| 8.2/8.3, degenerate pairs | x = 0, y = 0 | 5(1 − 5ε)/6 ≤ 1 + ε; T(x, x³ − y²) ≤ 36·T(W) | ✓ | none |
| 7.2 and 7.3, prose | 11a1; ε = 1/(3m + 8) | 12h = −3.70 ≤ 18.62 + log 1729 = 26.08; S/abs(Δ) = max(abs(j), abs(j − 1728)); (1 + ε)/(2(1 − 5ε)) = 1/2 + 1/(m + 1); 8·(3/2) + (log 1729)/12 = 12.62 < 13 | ✓ | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 1.1 | DiophantineApproximationAndTranscendence §0.2 | yes, main | yes | the absolute height, its computation in any number field containing x, and its independence of the field |
| 4.1 | EllipticCurves §4.1 | yes, main | yes | reduction predicates and the local minimal discriminant |
| 4.1(c), 9.1, 9.2, 10.2 | EllipticCurves §4.4 | yes, main | yes | Tate's algorithm, symbols, component counts, the algorithmic Ogg exponent; 4.1 uses it for (c) only |
| 5.1, Layer 8 | EllipticCurves Layer 4.5a | yes, main | yes | minimal discriminant ideals, obstruction exponents, global minimality |
| 8.3 | EllipticCurves Layer 4.5b | yes, main | yes | global minimal equations over ℤ |
| 8.2, 8.3, 9.2 | EllipticCurves Layer 8 | yes, main | yes | minimal pairs, the algorithmic conductor, the qualitative abc and modified Szpiro statements |
| 10.2 | EllipticCurves §4.2 | yes, main | yes | E₀ and the index |
| 7.1 | EllipticCurvePeriodsAndModularParametrizations §1.1 | yes, main | yes | the period lattice pinned by g₂ = c₄/12, g₃ = c₆/216; the same characterisation as Tau Ceti's |
| 7.1, 10.1 | EllipticCurvePeriodsAndModularParametrizations §1.7 | as this package's addition | yes | the area integral identity with integrability; elaborated in a copy of the supplier's file |
| 7.2 | EllipticCurvePeriodsAndModularParametrizations §5.2 | yes, main | yes | the lattice expression of h_Fal(E/F) for an arbitrary equation |
| 10.1 | EllipticCurvePeriodsAndModularParametrizations §§2.6, 5.1 | yes, main | yes | the Néron lattice is the period lattice of the reduced minimal model; h_Fal(E/ℚ) = −(1/2) log covol of it |
| Conventions, 7.2 | ArakelovGeometryAndAbelianHeights §3.1 | yes, main | yes | the Faltings height of an abelian variety over a number field |
| 9.1, 9.2 | TameSzpiro §1.2 | yes, open PR #5539 at fc4ccf4 | yes | over a DVR with perfect residue field where 2 and 3 are units, not assumed complete: ord Δ = componentCount + 1 at additive symbols, so f = 2; applied at ℤ_p and ℤ_(p) |
| 10.3 | AnalyticNumberTheoryPartI §3.1c | yes, main | yes | τ(n) ≤ D^B·n^ε from local factor bounds |
| 9.1 (second route), Scope | NeronModelsAndSemistableAbelianVarieties §§5.3b, 5.3e, 5.3g | yes, main | yes, for the Artin conductor | named as the owner of the Artin form and as a route not taken; not in *Needs:* or the contracts |

Every Mathlib and Tau Ceti file path in the contracts exists at the pins, and each listed name is in its file.

## Ownership and sources

- **Scope and ownership** is as in the design, with two changes:
  - the §1.7 statement is now "stated elsewhere and used here";
  - the NeronModels bullet is added.
- **Suppliers read.**
  - EllipticCurves, EllipticCurvePeriodsAndModularParametrizations, ArakelovGeometryAndAbelianHeights, DiophantineApproximationAndTranscendence, AnalyticNumberTheoryPartI and NeronModelsAndSemistableAbelianVarieties were read on main.
  - TameSzpiro was read at the head of #5539, a roadmap by another author.
  - The open pull requests that change a supplier are #3027, #4629, #4856, #5417, #6706, #6714, #6719 and #7026, most of them batch edits of many roadmaps. The overlap index, computed from their heads, finds no id this README cites that one of them drops.
  - #5417 is the only one that changes EllipticCurvePeriodsAndModularParametrizations, and it leaves Layer 1 unchanged.
  - NeronModelsAndSemistableAbelianVarieties §§5.3b, 5.3e and 5.3g, cited only after the overlap index was computed, keep their numbers and titles in #4856, #5417, #6719 and #7026.
- **Sources.** The only source is AAC26, which is machine-written and unrefereed and is used to locate statements only.
  - No passage is copied.
  - No line number is written in the README, the Lean file or the manifest.
  - No Lean declaration of this package carries an AAC26 identifier.
- **Topic.** `metadata.toml` takes `math.NT`.
