# Review of AdelicAlgebraicGroups (pull request #6701 at 6e8ac8e)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 686 changed lines since `2eed295`. I checked the six new sections (§§1.5a, 2.6, 3.4a, 4.1a, 4.2a, 4.5a), the replaced §1.5 locator and the edited introductions, Scope and supplier contracts: source locators against the sources, every supplier and library citation against `main` and the pins, each new target on worked instances (no mathematical error turned up), and its ownership against the closest roadmaps on `main`. Three of the new sections restate theorems that roadmaps on `main` already own (OrbitMeasuresOnAdelicGroups §§2.6 and 3.4a, DiscreteSeriesCoefficientsAndAutomorphicMetrics §7.5a, HermitianFormsAndLattices §6.0), and this pull request does not carry the changes in those roadmaps that would leave each object with one owner.

## R01 (P2) — §§2.6 and 3.4a restate OrbitMeasuresOnAdelicGroups §§2.6 and 3.4a, which own these targets on `main`

**Why it matters.** Once this merges, two roadmaps on `main` own the same five targets under the same ids and slugs:

- in §2.6: *top-form-measure*, *tamagawa-measure-unipotent-radical* and *homogeneous-gauge-measure*;
- in §3.4a: *tamagawa-multiplicative-group* and *tamagawa-number-unipotent-radical*.

OrbitMeasuresOnAdelicGroups's consumers cite its copies (HermitianFormsAndLattices §§6.0b, 6.1(f), 6.2, 6.5, and GeometryOfNumbersAndQuadraticArithmetic §3.3). The Summary of OrbitMeasuresOnAdelicGroups, which says AdelicAlgebraicGroups "builds these for connected reductive groups" and that it extends that theory, becomes false.

**How I know.**
- `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/OrbitMeasuresOnAdelicGroups/README.md` is on `main` and this pull request does not change it.
  - Its §2.6 is at line 33, with the three targets at lines 39, 91 and 133.
  - Its §3.4a is at line 285, with the two targets at lines 287 and 345.
  - Line 556 reads "This roadmap owns: the measure of a nowhere vanishing top form".
- This pull request adds headings with the same ids and titles to `TauCetiRoadmap/AdelicAlgebraicGroups/README.md`:
  - §2.6 at line 2149 and §3.4a at line 3551, with the targets at lines 2160, 2201, 2251, 3557 and 3618;
  - Scope, line 6394, claims them for Layers 2 and 3.
- The two texts largely coincide:
  - §2.6: 2547 words in matching runs, sequence ratio 0.73;
  - §3.4a: 1412 words, ratio 0.66.
- The README never names OrbitMeasuresOnAdelicGroups.
- #3027 does not settle the duplication either. It does not touch OrbitMeasuresOnAdelicGroups. Its HermitianFormsAndLattices §6.0b Route still cites "OrbitMeasuresOnAdelicGroups §3.4a *tamagawa-number-unipotent-radical*", while its §6.0 is marked a corollary of AdelicAlgebraicGroups §3.4a.

**Smallest change.** OrbitMeasuresOnAdelicGroups cites this roadmap as a supplier, so this roadmap cannot cite it back. Choose one of two repairs:

- **(a) Complete the move down in this pull request.** OrbitMeasuresOnAdelicGroups §§2.6 and 3.4a keep their ids but replace the five statements with citations of AdelicAlgebraicGroups §§2.6 and 3.4a. It keeps *tamagawa-central-induced-quotient*. Its Summary, headline theorems (1) and (3), Scope and supplier contract change to match.
- **(b) Drop §§2.6 and 3.4a here.** Then §4.1a goes too: *tamagawa-torus-ono* uses *tamagawa-multiplicative-group* and *homogeneous-gauge-measure* (iii). So do the lines that name the dropped sections in the Scope, the Layer 2, 3 and 4 introductions and §2.5.

## R02 (P2) — §4.5a restates DiscreteSeriesCoefficientsAndAutomorphicMetrics §7.5a; the change that would make that section a corollary is left in #3027

**Why it matters.** DiscreteSeriesCoefficientsAndAutomorphicMetrics owns class-set integration on groups compact at infinity, on `main`. That covers four statements:

- the integration formula;
- `vol = vol(G_∞J/A_∞)·mass J`;
- independence of the representatives;
- `mass J′ = [J : J′]·mass J`.

*class-set-integration* (§4.5a) states all four, for the same groups, with that section's Checks: GL₁ over ℚ, `mass = 1/2`; an index-two subgroup with `mass = 1 = 2·(1/2)`; and the norm-one torus with `mass = |Cl|/|μ(k)|`. If this part merges on its own, `main` has two owners.

**How I know.**
- In `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/DiscreteSeriesCoefficientsAndAutomorphicMetrics/README.md`:
  - §7.5a is at line 166;
  - its Scope, line 386, owns, "for groups compact at infinity, the class-set integration formula, the class-set inner product, the mass".
- In this pull request's README, the target is at line 5414 and Scope line 6410 claims it.
- #3027 adds to that §7.5a a line "*Corollary of:* AdelicAlgebraicGroups §4.5a" for its Integration formula, Volume and Independence clauses, and narrows its Scope. This part does not carry that change, although the description says each part can merge on its own.

**Smallest change.** Bring #3027's change to DiscreteSeriesCoefficientsAndAutomorphicMetrics §7.5a and its Scope into this pull request, or hold §4.5a back for the part that carries it. That roadmap's *Needs* cite AdelicAlgebraicGroups §§2.3, 2.4 and 3.4, so it cannot be cited from here.

## R03 (P2) — *tamagawa-quadratic-norm-torus* (§4.1a) restates HermitianFormsAndLattices §6.0

**Why it matters.**
- On `main`, HermitianFormsAndLattices §6.0 proves `τ(U(1)_{E/F}) = 2` for every quadratic extension `E/F` of number fields.
- The new target proves `τ(R¹_{E/F}G_m) = 2`, which is the same statement.
- Its ℚ(i) Check repeats that section's Check: `U(1)(ℚ_2)` has volume `2`, `L(1, η)^{−1} = 4/π`, the stabilizer is `μ_4`, and `(4/π)·π·2/4 = 2`.

**How I know.**
- `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/HermitianFormsAndLattices/README.md`, line 2124, has "### 6.0 The Tamagawa number of the norm-one torus".
- Lines 2126–2127 there read "Prove that `τ(Res_{E/F} G_m) = 1` and `τ(U(1)_{E/F}) = 2`".
- This pull request adds the new target at README line 4450.
- #3027 marks HermitianFormsAndLattices §6.0 "*Corollary of:* AdelicAlgebraicGroups §3.4a … and §4.1a (*tamagawa-quadratic-norm-torus*". This part does not carry that change.

**Smallest change.** Choose one:

- Bring #3027's HermitianFormsAndLattices §6.0 change into this pull request. It cites §3.4a, so it goes with repair (a) of R01.
- Or demote the target to a Check of *tamagawa-torus-ono*, without a slug: `H¹ = ℤ/2`, and `Ш¹` is trivial by the cyclic Hasse norm theorem.

## C01 — §4.1a cites *homogeneous-gauge-measure* (iii) "without the hypothesis on characters", a case that (iii) does not state

- The *Needs* of *tamagawa-torus-ono* (lines 4435–4436) cite §2.6 *homogeneous-gauge-measure* (iii) "without the hypothesis on characters, for the exact-sequence formula".
- Clause (iii) (line 2272) assumes that `X*(G_{F̄}) → X*(H_{F̄})` is injective with finite cokernel.
- For `1 → T_1 → T_2 → T_3 → 1` that restriction is onto, with kernel `X*(T_3)`, so (iii) never applies.
- The case is argued only in the Route of *homogeneous-gauge-measure* (lines 2340–2348). Its conclusion, `τ_{G/H}` from `τ_G` and `τ_H`, is stated by no target.

Fix by one of:
- adding it to *homogeneous-gauge-measure* as a clause (iv), on the strength of [Oesterlé], Chapter III, Theorem 3.3, and citing (iv);
- moving the paragraph into the Route of §4.1a, which already says the exact-sequence formula is "proved as part of this target".

## C02 — "ReductiveGroups Layer 6A, item 1" names no item; the filtration is in §6A.1

- This locator appears at lines 2223, 2242, 3649, 3665 and 6842.
- ReductiveGroups numbers Layer 6A as §§6A.1–6A.4. Line 2787 of its README on `main` is "### 6A.1 Equivariant vector layers and regular sections", and there is no "item 1".
- Write "ReductiveGroups §6A.1".

## N01 — "strong approximation with respect to `S`" is used for sets without the archimedean places

- The Layer 4 introduction (line 4245) and Scope (line 6409) use the phrase for any nonempty finite `S`.
- Line 4508 defines it only for `S` containing every archimedean place, as `Approximation.HasStrongApproximation`.
- Spell out the density as §4.2a does: `G(F)·∏_{v∈S}G(F_v)` dense in `G(𝔸_F)`.

## Questions for the author

- #3027 makes DiscreteSeriesCoefficientsAndAutomorphicMetrics §7.5a and HermitianFormsAndLattices §6.0 corollaries of this roadmap. It leaves OrbitMeasuresOnAdelicGroups untouched while adding the same §§2.6 and 3.4a here. Which roadmap is meant to own *top-form-measure* through *tamagawa-number-unipotent-radical*? The answer chooses between repairs (a) and (b) of R01.

## Verified sound

| target or change | test | computed values | result |
|---|---|---|---|
| §1.5 locator, [Borel] §5.5 replaced by [Oesterlé] I, Proposition 5.3 and Corollary 5.4, p. 23 | read both passages | Borel 5.5 is only an equivalence lemma; Oesterlé gives modulus `\|det Ad\|^{−1}`, unimodular reductive, commutative, unipotent | new locator states what is used |
| *lattice-stabilizers* (c) Check | the conjugate `U` at `p` multiplied out | entries `[[a, pb], [c/p, d]]`; fixes `pℤ_p ⊕ ℤ_p`, not `ℤ_p²` | agrees |
| *top-form-measure*, scaling and units | `\|dT/T\|_p` on `ℤ_p^×`; `x ↦ 2x` over ℝ, ℂ, ℚ₂ | `1 − 1/p`; factors `2`, `4`, `1/2` | agrees |
| *tamagawa-measure-unipotent-radical*, modular character | `ax + b` group in coordinates `(a,0)(1,b′)`; `B ⊂ SL₂` | left Haar `da db/a² = (da/a)db′`, `Δ = a₀ = χ`; `χ(a(t)) = t²` | matches §2.2's Mathlib convention |
| *homogeneous-gauge-measure* (i) Checks | `B ⊂ SL₂`; `SL₂ × G_m` on `𝔸²`; affine group on `𝔸¹` | left `du∧dt/t³`, right `du∧dt/t`; stabilizer `≅ B` acts by `s² ≠ 1` | no invariant form, as stated |
| *homogeneous-gauge-measure* (iii) Check | local masses for `GL₂ → PGL₂` | `(1−q⁻¹)(1−q⁻²)/(1−q⁻¹) = 1−q⁻² = #PGL₂(𝔽_q)q⁻³`; `GL₂(𝒪_v)` onto `PGL₂(𝒪_v)` | agrees |
| *tamagawa-multiplicative-group*, `F = ℚ` | `μ¹` of the fundamental domain `{1} × ℤ̂^×` | `1 = κ_ℚ` | agrees |
| *tamagawa-multiplicative-group*, `F = ℚ(i)` | class number formula; archimedean form `2dxdy/\|z\|_ℂ` | `κ = 2π/(4·2) = π/4`; `μ¹ = 2π·(1/2)/4 = π/4`; `dt/t` gives `π/2` | normalization as stated |
| Route of *tamagawa-multiplicative-group*, local zeta | `z(1_{𝒪_v}, 1, s)` with `d^×x` of §0.4 | `(1 − q^{−s})^{−1}`; `ν_T = \|d_F\|^{−1/2}d^×x` | agrees |
| *tamagawa-number-unipotent-radical* | `τ(G_a)` and a composition series ([Oesterlé] Example 5.14(1), Introduction p. 13) | each step `vol(𝔸/F) = 1` | agrees |
| *tamagawa-torus-ono* | `T = G_m`; norm-one torus of `ℚ(i)/ℚ` | `H¹(Γ, ℤ) = 0`, `τ = 1`; `H¹(C₂, ℤ_−) = ℤ/2`, `Ш¹ = 1`, `τ = 2` | agrees |
| Route of *tamagawa-torus-ono*, final lemma | compared with [Oesterlé] IV 3.2(e) | multiplicative, trivial on `Res_{E/F}G_m` ⇒ trivial | matches the source |
| *tamagawa-quadratic-norm-torus* ℚ(i) Check | volumes `π`, `2`; `4/π`; `\|μ_4\|` | `(4/π)·π·2/4 = 2`; `i = (1+i)/(1−i)` is not `u/ū` | agrees (and with HermitianFormsAndLattices §6.0) |
| *strong-approximation-any-places* | `D¹`, `S = {p}` split; `S = ∅` | `D¹(ℚ_p) ≅ SL₂(ℚ_p)` noncompact; [Rapinchuk] p. 7 excludes `S = ∅` | hypotheses match Theorem 2.3 |
| *class-set-integration* Checks | `GL₁/ℚ`; index-two `U′`; imaginary quadratic norm torus | `mass = 1/2`; `mass(U′) = 1 = 2·(1/2)`; stabilizers `μ(k)` | agrees |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 | ReductiveGroupsPartII RG2.4 (`Decomposition.modularCharacter_eq_one`) | yes, RG2.4.4 *iwasawa-integration-and-unimodularity*, on `main` and at this head | yes | `G(E)` unimodular, connected reductive, nonarchimedean `E` of any characteristic |
| 1.5a | Mathlib `Submodule.IsFullLattice` | yes, at the pin | yes | spanning finitely generated submodule |
| 1.5a | §4.3 *Stable lattices for compact p-adic matrix groups* | yes | yes | |
| 2.5 | AnalyticNumberTheoryPartI §2.18a | yes, `main` | yes | `L_F(s, Ind σ) = L_M(s, σ)` for finite separable `M/F`, finite-image `σ` |
| 2.6 | ReductiveGroups Layer 3A (3A.2, 3A.5d, 3A.5f) | yes, `main` | yes | 3A.5f names `TauCeti.SchemeAction.smooth_toOrbit_of_charZero` |
| 2.6, 3.4a | ReductiveGroups Layer 6A, "item 1" | as §6A.1 | yes | locator wrong (C02) |
| 2.6 | ReductiveGroupsPartII RG2.0 *smooth-group-analytic-charts* | yes | yes | charts, analytic change of variables |
| 2.6 | ReductiveGroupsPartII RG2.3.7 *lang-theorem* | yes | yes | (c) surjectivity and lifting |
| 2.6 | AnalyticNumberTheoryPartII §5.3f | yes | yes | `dx_v(𝒪_v) = 1` |
| 2.6 | Mathlib `ImplicitFunctionData.implicitFunction`, `MeasureTheory.Measure.addHaarMeasure` | yes | yes | |
| 2.6 | Tau Ceti `TauCeti.PointTopology.isClosedEmbedding_comap_of_surjective` | yes | yes | closed embedding of points over a T1 ring |
| 3.4a | AnalyticNumberTheoryPartII §§5.3h, 5.3j, 5.3k | yes | yes | idele-scalar factor `\|a\|^{−dim V}`; `d^×x_v`; stages |
| 3.4a | Mathlib `NumberField.dedekindZeta_residue`, `NumberField.tendsto_sub_one_mul_dedekindZeta_nhdsGT` | yes | yes | |
| 3.4a | Tau Ceti `TauCeti.dedekindZeta_eulerProduct_hasProd` | yes | yes | |
| 4.1a | ClassFieldTheory layers 0, 11 | yes | yes | Tate–Nakayama; global class formation |
| 4.1a | ClassFieldTheory layer 13 | yes | yes | cyclic Hasse norm theorem |
| 4.1a | Mathlib `groupCohomology.coindIso`, `groupCohomology.H1ofAutOnUnitsUnique` | yes | yes | Shapiro; Hilbert 90 |
| 4.1a | Tau Ceti `TauCeti.CommHopfAlgCat.geometricCharacterGroup`, `instGeometricCharacterGroupGaloisAction` | yes | yes | |
| 4.1a | §2.6 *homogeneous-gauge-measure* (iii) "without the hypothesis on characters" | yes | no | case only in the Route (C01) |
| 4.2a | §4.2 *strong-approximation-sufficiency*, `Approximation.HasStrongApproximation` | yes | yes | `S ⊇ ∞` |
| 4.5a | AnalyticNumberTheoryPartII §5.3k | yes | yes | unfolding |
| 4.5a | §3.4, §4.4, §4.5 targets named in *Needs* | yes | yes | |
| Scope | GeometryOfNumbersAndQuadraticArithmetic §3.3.4 | yes | yes | the `SO(Q)` case |

- **Source locators:** 26 checked against the text ([Oesterlé] 19, [Borel] 2, [Rapinchuk] 2, [Loeffler] 2, [Arthur] 1). Each locates what is cited.
- **Library declarations:** 12 opened at the pins (Mathlib 7, Tau Ceti 5), each present with the cited meaning.
- **Citations resolved:** 14 cross-roadmap citations against `main`, and 22 internal targets named by the new sections.
- **Scope of the change:** no file outside this folder changes beyond the pull request's own ten other folders. No layer, heading, item or id is removed. The 38 removed lines are rewraps and the §1.5 locator.
- **Dependency check:** `depcheck: 38 roadmaps, 151 edges, 0 problem(s)`.
- **Elaboration:** `lake env lean` on `TauCetiRoadmap/AdelicAlgebraicGroups/Suggested.lean` exits 0, with 19 `declaration uses sorry` warnings, no other warning and no error. `Suggested.lean` is unchanged, so no `#check` comparison of declarations was needed.
- **Other open pull requests on this roadmap:**
  - #4856 conflicts textually with this head in the README. The ids do not clash: this pull request adds §2.6, and #4856 adds §§2.8, 2.9, 3.9 and 4.15. Whichever merges second is rebased on the first.
  - #3027 and #5417 merge cleanly.

Overlap check: OrbitMeasuresOnAdelicGroups (on `main`; results-and-headings 0.74, vocabulary 0.23) owns the §2.6 and §3.4a targets added here (R01). DiscreteSeriesCoefficientsAndAutomorphicMetrics §7.5a and HermitianFormsAndLattices §6.0 (on `main`) are R02 and R03. HermitianFormsAndLattices §2.5(d) states the `SU(V)` case of §4.2a from [Rapinchuk]: a consumer's special case, not a second owner. ReductiveGroupsPartII and GlobalFields (vocabulary 0.17) share no object.

Source independence: 11 changed passages (the 10 new targets with their Routes, and the §1.5 locator) compared with 5 sources (changed passages only): [Oesterlé], [Borel], [Rapinchuk], [Loeffler], [Arthur]. None follows a source's wording beyond the statement of the theorem. The largest share cites [Oesterlé] (8 of 11). Arrangement was not compared, since no layer is added, removed or reordered. The shared wording found is with other roadmaps (R01–R03), not with sources.

Research link: these are the classical inputs to Tamagawa numbers: Ono's torus formula (1963), Oesterlé's 1984 treatment of non-reductive groups, Tate's residue computation, Kneser–Platonov strong approximation, and Gross's class-set masses (1999). Downstream, they feed the mass formulas of GeometryOfNumbersAndQuadraticArithmetic and the unitary-group arithmetic of the RiemannHypothesisForDirichletLFunctions family.

## Not verifiable

- [Weil], *Adeles and Algebraic Groups*, Chapter II §§2.2, 2.4 (§§2.6, 3.4a): no legal copy available.
- [Tate], thesis §§4.3, 4.4, in Cassels–Fröhlich (§3.4a): no legal copy available.
- [Ono] (1963) (§4.1a): no legal copy available. The lemma used was checked through [Oesterlé] IV 3.2(e).
- [Kneser] (1965) (§4.2a): no legal copy available. [Rapinchuk], Theorem 2.3, attributes the theorem to it.
- [Platonov–Rapinchuk], §7.4 (§4.2a): no legal copy available.
- [Gross] (1999), Proposition 1.4 (§4.5a): no legal copy available. It was checked through [Loeffler], Remark 3.1.6.

Automatic checks set aside as false positives: a rerun of the folder check without the pull request's list of its own folders counted the ten other roadmap folders of this pull request as changes outside this folder; the citation scan's "Lean names found nowhere" are names the README plans (for example `Approximation.HasStrongApproximation`, declared at `Suggested.lean` line 350), not library citations.

## Source issues

- none

## For the human reviewers

- Should a consumer statement marked "*Corollary of:*" a supplier target count as a citation rather than a second statement? #3027 uses this device for DiscreteSeriesCoefficientsAndAutomorphicMetrics §7.5a and HermitianFormsAndLattices §6.0. The README checklist does not settle the question, and R02 and R03 accept it as a repair.
