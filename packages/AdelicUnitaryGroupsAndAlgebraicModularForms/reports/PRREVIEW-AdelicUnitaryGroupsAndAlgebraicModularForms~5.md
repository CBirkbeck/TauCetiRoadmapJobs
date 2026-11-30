# Review of AdelicUnitaryGroupsAndAlgebraicModularForms (pull request #3298 at 53ce722)
Folder: `TauCetiRoadmap/ShortGRH/AdelicUnitaryGroupsAndAlgebraicModularForms/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 732 changed lines since `30bd232`. The review checked the new Layer 8 (8.1–8.8), the sixteen new *In standard terms* paragraphs and the rewritten overview against their suppliers on `main` and at this head, and against computed instances. No stated result was found false. Changes are needed for two findings:

- 8.2 gives its own definition of the unitary group scheme `U(J)`, which HermitianFormsAndLattices §0.1 on `main` already owns;
- the pull request changes the umbrella generator, its tests and `umbrellas/GRH.toml`, which lie outside the roadmap folders.

There are two small corrections and one format note. The human reviewers decide one point: whether to accept the tooling change here.

## R01 (P2) — 8.2 defines the unitary group scheme `U(J)` itself, but HermitianFormsAndLattices §0.1 on `main` owns it

Layer 8 exists to compare the route's objects with the standard ones. 8.2 defines its own algebraic group instead of taking the owner's. An implementer would then build a second carrier for the unitary group scheme beside HermitianFormsAndLattices' `U(V)`, and 8.2–8.8 would be comparisons with that copy.

At line 1888, 8.2 makes `U(J)` "the affine algebraic group over `E⁺` whose points over an `E⁺`-algebra `R` are the `g ∈ GL_n(E ⊗_{E⁺} R)` with `g*Jg = J`", a closed subgroup of `Res_{E/E⁺}GL_n`. HermitianFormsAndLattices §0.1 on `main` defines `U(V)` as exactly that: the closed subgroup scheme of `Res_{E/F} GL_E(V)` whose points over an `F`-algebra `R` are the `E ⊗_F R`-linear automorphisms of `V ⊗_F R` preserving `h_R`. Its form convention (conjugate-linear in the first variable) is this roadmap's. For `V = (E^n, h_J)` the two are the same group. This roadmap already cites HermitianFormsAndLattices (§§1.1, 1.2, 3.1, 3.5), but neither the *Needs:* line of 8.2 nor *Results taken from other roadmaps* names §0.1.

Smallest change: write "the unitary group `U(J)` of `(E^n, h_J)` over `E⁺` is the group scheme `U(V)` of HermitianFormsAndLattices §0.1 for `V = (E^n, h_J)`". The description of its points may stay as the reading used here. Add §0.1 to the *Needs:* line of 8.2 and to *Results taken from other roadmaps*.

## R02 (P2) — The pull request changes the umbrella generator, its tests and `umbrellas/GRH.toml`, outside every roadmap folder it carries

A roadmap pull request is approved as roadmap content. As it stands, approving this roadmap's Layer 8 also approves a change to how the generator builds every umbrella. That change cannot be reviewed by the tooling's maintainers on its own, or reverted on its own.

Against `main`, the pull request changes:

- `.github/scripts/gen_umbrella.py` (129 lines);
- `.github/scripts/test_gen_umbrella.py` (146 lines added);
- `.github/scripts/README.md` (22 lines);
- `umbrellas/GRH.toml` (11 lines), which sets `exclude_layers = ["Comparison with the standard theory"]`.

None of these is in a roadmap folder. Layer 8 does not depend on them. No section of Layers 1–7 names a Layer 8 section on its *Needs:* line. The README says so above 8.1.

Smallest change: move the four files to a pull request of their own, merged before or with this one. Alternatively, the human reviewers can approve that part here explicitly.

## C01 — The *Needs:* lines of 8.1, 8.2 and 8.7 omit inputs that their proof routes use

An implementer who follows these routes is not told where the inputs live:

- **8.1 (a).** The last sentence uses Suslin's theorem. Mathlib has it as `MeasureTheory.AnalyticSet.measurableSet_of_compl` (`Mathlib/MeasureTheory/Constructions/Polish/Basic.lean`, line 524).
- **8.2 (c).** The route uses two inputs:
  - Sylvester's law at the real places, which is HermitianFormsAndLattices §2.2;
  - that the norm of an unramified quadratic extension of local fields maps units onto units, for which no source is named (a locator or an owner would do).
- **8.7 (b).** The route uses `GL_n(E_w) = P(E_w)GL_n(𝒪_w)`, which is ReductiveGroupsPartII RG2.4.4 (Cartan and Iwasawa decompositions).

Adding these to the three *Needs:* lines suffices.

## C02 — 8.4 (a)–(b) and AbelianSchemesWithThetaStructuresAndTheirCohomology §10.5, both added here, prove the same lemma twice

Both sections prove the same lemma for two group-ring algebras:

- an element of the group ring preserves the `K`-fixed vectors of every representation exactly when its coset function is left `K`-invariant;
- it then acts as the Hecke operator of that function, and its image is the whole Hecke algebra.

8.4 states it over `ℂ` for an arbitrary group and subgroup. §10.5 states it over any commutative ring `k` for `(GU⁺, K(𝔑))`. The Origin line of 8.4 (line 1991) records the overlap.

AbelianSchemesWithThetaStructuresAndTheirCohomology already consumes this roadmap. So stating 8.4 (a) over an arbitrary commutative coefficient ring would let §10.5 cite it rather than prove it again. This is an option; nothing stated is wrong.

## N01 — The overview's headline paragraph (line 56) is now one sentence of about 230 words

It interleaves the five headlines with their standard forms. One sentence per headline, each followed by its standard reading, would read more easily.

## Verified sound

| Statement | Instances tried | Values computed (both sides) | Result | Change |
|---|---|---|---|---|
| 8.1 (a), (b) quotient integral = quotient measure | `G = ℝ`, `H = ℤ`, `β = 1_[0,1)`; `H = G`; `H = {1}` | `∫₀¹ F̄` vs Lebesgue on `ℝ/ℤ`: equal, both volumes 1; `H = G`: `c` vs point mass `c`; `H = {1}`: `∫_G F` both | holds | none |
| 8.1, groups of Layers 4–7 unimodular | `Z_γ` = centraliser in `U(J)(E⁺)` (7.1), discrete | counting measure unimodular; `G(s)` unimodular since `vol(Γ_V\G) < ∞` (1.1 (d), 4.3 (c)) | holds | none |
| 8.1 remark on `New.Space.quotMeasure` | [ShortProof] `Lib/Adelic/QuotientMeasure/Basic.lean` line 118, pinned commit | `Subgroup.quotMeasure = orbitMeasure count μ = μ.withDensity cutoff`: a measure on `G` | holds | none |
| 8.2 (a) `θ_V` | `h = xgx⁻¹` | `h*Jh = x^{-*}(g*σ_s g)x⁻¹ = x^{-*}σ_s x⁻¹ = J`; `θ_V(x⁻¹γx) = γ` | holds | none |
| 8.2 (b) split place | `n = 1`, `J = (a)` | `h_w̄ = h_w⁻¹` after identification; `U(J)(E⁺_v) ≅ E_w^×`, as the Check of HermitianFormsAndLattices §0.1 | holds | none |
| 8.2 (c) frames ⇔ local conditions | `E = ℚ(i)`, `n = 1`, `J = (2)`, `(3)` | `(2)`: `x₂ = (1+i)⁻¹`, `x̄·2·x = 1`, frame exists; `(3)`: needs `N(x) = 1/3` at inert 3, odd valuation, none | holds | none |
| 8.2 definition of `U(J)` | HermitianFormsAndLattices §0.1 on main | same functor of points for `V = (E^n, h_J)`, same convention; §0.1 not cited | second owner | R01 |
| 8.3 (b), (c) | `n = 1` over `ℚ(i)`; hyperbolic plane, `a = diag(t, t⁻¹)` | `n = 1`: `ht_V ≡ 1`, height bounded on compact quotient; plane: `λ ≍ t⁻¹`, `ht ≍ t`, `‖a‖ ≍ t^C` | consistent | none |
| 8.3 remark: (c) fails globally | `γ = (3+4i)/5 ∈ U(1)(ℚ)` | `ht_V(γ) = ht_V(1) = 1`; split 5-adic factor gives `‖γ^k‖ ≥ 5^k`, unbounded | holds | none |
| 8.3 (c) root combination | types `C_r`, `BC_r`, `r = 1, 2` | `2e₁ = 2Σ(e_i − e_{i+1}) + 2e_r` (`C_r`: coefficient 1 on `2e_r`), all positive | holds | none |
| 8.4 (a), (b) | `S₃`, `K = ⟨(12)⟩` | `a = (13)`: `(12)(13)K = (132)K ≠ (13)K`, `a ∉ 𝔄(K)`; `(13)+(23) ↦ 1_{G∖K}`, acts as 2 on trivial; `(12) − 1 ↦ 0` | holds | none |
| 8.4 (b) vs SR.1.2 and AFORG §0.6 | action of `1_{KgK}` | `Σ_{xK⊂KgK} π(x)v` = §0.6 operator of `KgK`; SR.1.2's right action of `[Kg⁻¹K]` not used | consistent | none |
| 8.4 vs AbelianSchemes §10.5 | the two statements | same lemma: membership ⇔ left invariance, surjection, kernel; over `ℂ` vs over `k` | proved twice | C02 |
| 8.5 setup `ζ_l` | Schur orthogonality; `n = 1` | `⟨ζ, π(z)ζ⟩ = d·d⁻¹c(z) = c(z)`; `π_l(e_l)ζ_l = ζ_l`; `n = 1`: `c` a character, `d = 1` | holds | none |
| 8.5 (a) cuspidality | `N_a` fixing `A`, trivial on `A^⊥/A` | equals unipotent radical of `Stab(A)` (trivial on `V/A^⊥` by unitarity); 5.4 integral = constant term at `θ_V(g)` | holds | none |
| 8.5 (d) multiplicities | `n = 1`, `U(1)` | `𝒜(V, e_l, K) ≅ ⊕` Hecke characters `χ` of `U(1)` with `χ_∞ = c_l`, `χ_f` `K_V`-fixed, `m = 1`; `A_∞` trivial | holds | none |
| 8.6 (a), (b) | trivial weight; `n = 1`, `e_τ = 1` | `φ_ι = ι∘φ`, gauge `|ιφ|_p`; `e = 1`: `ι(γ̄_τ)⁻¹ι(γ̄_τ)` cancels, `Γ`-invariance holds | holds | none |
| 8.7 (a) | `n = 2`, `T = {1}` | `p_T Z(1 − p_T)` = upper corner; each `u` hit `q³ = q^{n² − |T|(n−|T|)}` times | holds | none |
| 8.7 (b), (c) | `n = 2`, `h = diag(ϖ, 1)` | translate invariant only under `hK(1)h⁻¹ ∌ [[1, ϖb],[0, 1]]`, `b` unit: supercusp, not cuspidal at `w` | holds | none |
| 8.8 (b) | `a = 1`, `K = K₀` | `J^V(e_l, 1_{K₀}) = vol(K₀)·dim = Σ m·dim Π_f^{K₀}`; gap `513n³` gives order `13n³` (5.2 (a)) | holds | none |
| 8.8 (c) | hypotheses of 7.13, 7.10 (b) | gap `500n³ + 10n⁵` for `s`, `s′` ≥ `500n³`; `U(J)`, `U(J′)` inner forms | holds | none |
| 6.4 In standard terms, `π_l ≅ ρ^∨` | coefficient at `L = ⟨v⁺, ·⟩` | `⟨L, ρ^∨(z)L⟩ = conj⟨v⁺, ρ(z)v⁺⟩ = ∏ c_{l_τ}(z_τ)` (6.2 (c)); gap vacuous for equal signs | holds | none |
| 5.2 In standard terms | `conj e_l(x)/e_l(1)` | `d_l c_l(x)/d_l = c_l(x)`; matches 5.2 (d) and HDS 9.4 (a) | holds | none |
| 5.3 In standard terms | `a = x_W⁻¹X` | `a*σ_s a = X*J_W X = 0`; `N_a ↦` unipotent radical through `θ_W` | holds | none |
| 3.3 In standard terms | `a*Ja = J′`, `γ ∈ U(J′)` | `(aγa⁻¹)*J(aγa⁻¹) = a^{-*}γ*J′γa⁻¹ = J` | holds | none |
| Headline 7.13 (standard form) | `n = 1` | no `T`, cuspidality vacuous; 7.13 and the overview both assume `n ≥ 2` | holds | none |
| Headlines 3.3 (a), 4.4, 5.4, 6.4 (a) | diff, `Suggested.lean` | statements unchanged; `Suggested.lean` unchanged, names all five as not statable | holds | none |
| Out-of-folder change | `git diff --stat` | 4 files, 285 additions, 23 deletions outside roadmap folders | outside folder | R02 |

- Source locators: the change adds no literature locator. The sampled sections are 1.1, 3.1, 3.2, 5.2, 6.1, 7.1, 7.2, 7.10, 8.1, 8.2, 8.4 and 8.6. Each was checked where the change touches or relies on it. 2.3, 3.9 and 6.5 are untouched and unaffected.
- Cross-roadmap citations resolved (31), on main unless marked as at this head:
  - AnalyticNumberTheoryPartII §5.3k;
  - AdelicAlgebraicGroups §§1.1, 1.4, 3.1, 3.4, 3.5;
  - ArithmeticLocallySymmetricSpaces ALS.F.6 (i), (iii), (iv);
  - AutomorphicFormsOnReductiveGroups §§0.6, 2.4, 4.2, 7.4, 7.5;
  - SmoothRepresentationsOfLocalGroups SR.1.2;
  - HermitianFormsAndLattices §§0.1, 1.2, 2.1, 2.2, 3.1;
  - ReductiveGroupsPartII RG2.4.4;
  - HolomorphicDiscreteSeriesOfUnitaryGroups §§4.1 (c), 5.2 (d), 5.3 (c), 5.4 (b)–(e), 6.1 (a), (e), (f), 9.3 (a), (b), (d), 9.4 (a), (b), 9.5 (a) (at this head);
  - IntegralRepresentationsOfGeneralLinearGroups §7.1 (c) (at this head);
  - AbelianSchemesWithThetaStructuresAndTheirCohomology §10.5 (at this head).
- Library declarations opened at the pins:
  - `TauCeti.PointTopology.isClosedEmbedding_comap_of_surjective` (`TauCeti/Topology/Algebra/PointTopology/Functoriality.lean`, line 110);
  - `IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap` (`TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/Basic.lean`, line 476);
  - `MeasureTheory.AnalyticSet.measurableSet_of_compl` (`Mathlib/MeasureTheory/Constructions/Polish/Basic.lean`, line 524);
  - `Matrix.SpecialLinearGroup.diagonal_transvection_induction'` (`Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean`, line 708).
- Automatic checks: only the check for changes outside the roadmap folders fails (4 files; R02). Dependency check: `depcheck: 45 roadmaps, 393 edges, 0 problem(s)`. No route section's *Needs:* line names a Layer 8 section.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file has no declarations, so there is no `#check` comparison to make; it is unchanged from `main`.
- Record check: all 7 layers of the README at `30bd232` keep their ids and titles. No item or statement is removed. Layer 8 is new.
- Overlap check: read HermitianFormsAndLattices, ThetaLiftsForDefiniteUnitaryGroups, ThetaKernelsForUnitaryDualPairs, RowTowerAndRallisIdentities, AdelicAlgebraicGroups (open revisions), and DeterminantsOfThetaLiftChains, SiegelWeilAndRallisFormulasOnUnitaryGroups, WeilRepresentationsOnBanachSpacesOfData (main). Shared objects and their owners:
  - the unitary group scheme `U(J)` is owned by HermitianFormsAndLattices §0.1 (R01);
  - the comparison of group-ring level algebras with Hecke algebras belongs to this roadmap for `𝔄(K)` (8.4) and to AbelianSchemesWithThetaStructuresAndTheirCohomology §10.5 for `𝓗(𝔑)` (C02);
  - `G(s) ≅ U(J)(𝔸)` is owned here (8.2) and cited by SiegelWeilAndRallisFormulasOnUnitaryGroups.

Source independence: changed passages only. Ten changed passages were compared: 8.1–8.8, and the *In standard terms* paragraphs of 5.2 and 6.4. They were compared with the cited roadmaps and with two files of `[ShortProof]` at its pinned commit. The change adds no external literature locator. No wording is shared beyond formulas and standard names. The largest share of the README's locators is `[ShortProof]` (a line in every section of Layers 1–7, none in Layer 8). Contents: Layer 8 follows the order of the roadmap's own Layers 1–7: independent.

Research link: Layer 8 places the route's objects in the standard theory that the README's Origin lines name. These are cusp forms with discrete series at infinity (Harish-Chandra 1966; Borel, Park City 2007), Gross's algebraic modular forms (Gross 1999), and the simple trace-formula comparison for unitary inner forms (Labesse 2011; Harris–Labesse 2004; Arthur–Clozel 1989), which 7.13 adapts. Rests on the README.

## Not verifiable

- Of the `[ShortProof]` declarations, only `Subgroup.quotMeasure` and `New.Space.quotMeasure` were opened, the two that 8.1 makes a claim about. The rest are named by untouched text.
- The umbrella generator was not run on the repository. Its behaviour is outside this folder's review. Its test file has 41 tests, as the description says.

## Source issues

- none

## For the human reviewers

- The pull request changes `.github/scripts/gen_umbrella.py`, its tests, its README and `umbrellas/GRH.toml` (the new `exclude_layers` key). This review read those changes but did not judge them as tooling; approving them is for the generator's maintainers (see R02).
