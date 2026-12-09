# Review of AutomorphicSpectralTheoryPartII (pull request #4856 at 34bb553)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 64 changed lines since `6efc72c`. Accepted. The five contracts the change closes (Kostant centralizer, generic tensor semisimplicity, tempered strips, K-type growth, central-character lattice) are matched by AutomorphicFormsOnReductiveGroups §§2.10, 2.12–2.14 and AdelicAlgebraicGroups §4.15 at this head, with the same sign conventions, the same lattice and the complex-linear independence that `affine_lattice_interpolation` needs. The sentences added to the four AdelicAlgebraicGroups contracts that stay open describe §3.9 and the Conventions correctly. There is one small correction (the description does not say how this pull request is ordered against two others that also change this README) and there are two format notes about untouched text, carried over from the previous review; none blocks. One question for the author, about the K-type estimate in §3.1, and nothing for the human reviewers.

## C01 — The description does not say how this pull request is ordered against #4628 and #4629, which also change this README and conflict with it in other READMEs

A maintainer merging these three pull requests cannot tell from the text which one is to be rebased. Both #4628 and #4629 rewrite "SpectralManifolds SM3" as "SpectralManifolds Layer 3" in the *Needs* of §2.5 and §2.18 (lines 602 and 911). Those lines are outside this pull request's hunks, so the three edit this README without overlapping. The heads do conflict in AdelicAlgebraicGroups, AutomorphicLFunctionsAndLocalFactors, CongruenceSpectralGap, EndoscopicTransferAndUnitaryTraceComparison, IgusaVarietiesAndTorsionConcentrationPartII, LocalLanglandsCorrespondenceForG2 and ScholzeFunctorAndModpCohomologyOfTheLubinTateTower, and #4629 also conflicts in ExcursionOperatorsAndSpectralActionPartII. Neither head uses an id that this README now cites: their AdelicAlgebraicGroups adds §§1.6 and 5.4, and their AutomorphicFormsOnReductiveGroups stops at §2.7. The description says only "This touches roadmaps that broad open pull requests also edit." A sentence like the one it already gives for #4811 would settle it: "#4628 and #4629 also edit AdelicAlgebraicGroups and six or seven other READMEs. Whichever merges second merges `main` in and resolves those files. In AutomorphicSpectralTheoryPartII their edits and this one are disjoint."

## N01 — Untouched text: README, the Summary (line 3) and the proof route of §2.1 (line 492), say the roadmap follows a source

This is the previous review's N01, still unrepaired: "For the analysis on automorphic quotients it follows Beuzart-Plessis, Chaudouard and Zydor" and "Follow Lemma 2.4.3.1". Possible rewordings: "The analysis on automorphic quotients uses the weighted spaces of Beuzart-Plessis, Chaudouard and Zydor" and "Use the argument of Lemma 2.4.3.1".

## N02 — Untouched text: README, Scope and ownership (line 1563), gives ModularCurvesPartII §1.4a the bold title **Lattice sigma function**

This is the previous review's N02, still unrepaired. On `main`, that section is headed "Sigma, quasi-periods and the oriented Legendre relation". Use that title or drop the bold.

## Questions for the author

- The proof route of §3.1 (line 931) now takes its K-type estimates from AutomorphicFormsOnReductiveGroups §2.14. Because 𝔅 is Petersson-orthonormal, the absolute convergence of `Σ_v p(I_P(λ,f)v)p′(v)` needs `p′(v)≤C(1+κ_τ)^r` for Petersson-unit v of K-type τ. BPCZ gets this from [Wal92] §10.1, in the form `p(φ)≤c‖R(1+C_K)^rφ‖_Pet` (proof of Proposition 2.8.4.1, p.228). The two other inputs of that proof, the bound `dim≤c(1+κ_τ)^m` and the convergence of `Σ_τ(1+κ_τ)^{−N}`, are §2.14's `isotypic_mult_le` and `dim_le_casimir`. But `isotypic_seminorm_le` bounds one Fréchet seminorm by another and never involves the Petersson norm. Is the comparison meant to come from AutomorphicSpectralTheory §1.1, where the compact-picture topology agrees with the Sobolev topology of the unitary realization, together with the Casimir argument on K-types? If so, should §3.1's *Needs* list that section, or should a contract still ask for it? I found it stated in no section that §3.1 cites, and I did not open [Wal92].

## Verified sound

**Previous remarks** (the review of the text now on `main`). C01 is repaired: the Summary (line 5), the *Needs* of §0.2 (line 91), Scope (line 1563), the contracts (line 1689) and the docstring of `finite_rank_weierstrass_product` (lines 88–94) cite AnalyticNumberTheoryPartI §0.15. C02 is repaired: §2.1 reads "BPCZ §2.4.1, pp.202–203, and §2.4.3, Lemma 2.4.3.1, pp.204–205". N01 and N02 are not repaired. They lie in untouched text and stand above as `Untouched text:` notes.

**Adversarial table.**

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.4 annihilator, now from AutomorphicFormsOnReductiveGroups §2.12 | τ trivial; 𝔤𝔩₁ with weight λ; 𝔰𝔩₂ standard τ, V trivial (α=1); adjoint τ | P_z=X−z, rank 1; root t₋λz(α)=z(α+λ), while t_λ gives α−λ; V⊗τ: Ω=3/4=((1+1)²−1)/4; ranks 2, 3 | sign agrees with the Conventions (t₁z=z−1) | none |
| §1.5 generic semisimplicity, now from §2.13 | SL₂(ℝ), ξ trivial, τ standard; τ trivial | pieces I(1,λ±1); χ_{λ+1}=χ_{λ−1} iff λ=0, so Coll={0}; Red=odd integers; τ trivial gives Coll=∅ | "complement of the reducibility and collision hyperplanes" equals ℂ∖(odd∪{0}) | none |
| §1.6 tempered strips via §0.4, now from §2.10 | SL₂(ℝ); PGL₂(ℝ); SU(2) | split Y={0}, compact ρ+X*=ℤ: χ_{it}, χ_n; complementary χ_ν, 0<ν<1, outside; PGL₂: 1+2ℤ, D_k (k even) at λ=k−1; SU(2): 0∈ℤ is no character | containment only, as the §1.6 Check says; bplzz line 840 | none |
| §3.1 K-type bounds, now from §2.14 | K=SO(2); SU(2); K={±1} | Σ(1+n²)^{−r}<∞ iff r>1/2; Σ(n+1)²(1+cn(n+2))^{−r}<∞ iff r>3/2; sum is 2 for every r | dimension and summation inputs of BPCZ (2.8.4.4) covered | question |
| §§4.1, 4.6–4.8 central lattice, now from AdelicAlgebraicGroups §4.15 | GL₂/ℚ diagonal M, ω=1, level 3; Res_{E/ℚ}G_m, E imaginary quadratic; SL₂ | c_M¹=0: one point, two orbits (χ mod 3); rank-one lattice of even n, b₁≠0; c_M=0, finite set | ℂ-independent b_i satisfy the hypothesis `LinearIndependent ℂ b` of `affine_lattice_interpolation` | none |
| Four contracts kept, with sentences on AdelicAlgebraicGroups §3.9 | GL₂(ℝ), K∞′=n(1)O(2)n(1)⁻¹ | n(1)⁻¹diag(1,−1)n(1)=[[1,2],[0,−1]]∉O(2), so K∞′∩T(ℝ)={±I}, index 2 in {±1}²; K′ is admissible under §3.1 | "that condition is not required" is true; BPCZ §2.2.4 assumes good position | none |
| `finite_rank_weierstrass_product` | Λ=∅; Λ={0}; Λ={0,a}, p=0 | 1, never 0; z with derivative 1; z(1−z/a) with derivatives 1 and −1 | true; Lean file unchanged | none |
| `polynomial_zero_fiber_interpolation` | ψ≡0; ψ=exp; n=0 | ν≡0; ν=exp(Σz_j²), \|ν\|≤e^{nM²}e^{−‖y‖²}; ν constant 0 or 1 | true | none |
| `affine_lattice_interpolation` | n=k=1, a=0, b=1, A={0}; k=0, A=∅ | exp(z²)sin(πz)/(πz): 1 at 0, 0 on ℤ∖0, e^{−t²}sinh(πt)/(πt) on iℝ; (z₁−a₁)exp(z₁²) | true | none |
| Sample §0.4 (cited by the new §2.10 contract) | BPLZZ Lemma 2.19, p.13 | a*_T=h*_ϑ (split), it*_c=h*_{−ϑ}; Yϑ in the compact part (bplzz lines 621–631) | locator and statement agree | none |
| Sample §1.4 | BPLZZ Lemma 2.22, p.16 | S_i with δ(z)=ΣS_i(z)v_i; Kostant's Theorems 4.8–4.9 cited in the proof (bplzz lines 737–775) | agree; the source's t_λ sign is corrected here | none |
| Sample §1.5 | BPLZZ Lemma 2.25, p.20 | ξ in general position, I(σ_ξ)⊗τ semisimple, filtration by a₀-characters (bplzz lines 971–984) | agree | none |
| Sample §4.1 | BPLZZ Definitions 3.1–3.3, pp.21–22 | T-character is (χ_∞, character of H^T_G), T possibly infinite (bplzz lines 1063–1087) | agree | none |
| Sample §4.5 (§§4.6–4.7) | BPLZZ Lemmas 3.12–3.13 and the proof of 3.14, pp.26–27 | finite rank via Donnelly; finiteness of typical data; lattice L_M in c*_{M,ℂ}/a*_{M,ℂ} (bplzz lines 1263–1296) | agree; §4.15 supplies the lattice | none |
| Sample §4.8 | BPLZZ Lemma 3.14, pp.26–27 | μ^M∈M♯θ^W, μ^M(χ_∞)≠0, zero on χ^G_{σ_s} for every s, σ non-typical (bplzz lines 1277–1309) | agree | none |

- Source locators read against the text: 9 (bplzz 7: lines 621–631, 737–775, 803–850, 971–984, 1063–1087, 1263–1309; bpcz 2: lines 622–623, 1975–2042).
- Supplier sections read at this head: AutomorphicFormsOnReductiveGroups §§2.7, 2.10, 2.11, 2.12, 2.13, 2.14; AdelicAlgebraicGroups §3.1 (admissible maximal compact subgroup), §§3.9, 4.15; AutomorphicSpectralTheory §1.1. Each closed contract's sentence matches the cited section; neither supplier names this roadmap except in its list of consumers (AutomorphicFormsOnReductiveGroups line 1544, AdelicAlgebraicGroups line 5467).
- Cross-roadmap citations resolved: the six new ones (AutomorphicFormsOnReductiveGroups §§2.10, 2.12, 2.13, 2.14; AdelicAlgebraicGroups §§3.9, 4.15) are all on this head. #4628 and #4629 drop none of them and reuse none of their ids.
- Dependency check: `depcheck: 48 roadmaps, 192 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. Every changed file outside the folder belongs to a folder this pull request names as its own.
- Automatic checks at this head: all passed.
- Elaboration of `TauCetiRoadmap/AutomorphicSpectralTheoryPartII/Suggested.lean`: three `declaration uses sorry` warnings (lines 95, 108, 118) and nothing else. A probe file with `#check @name` for all ten declarations returned the signatures matching the README, with no binder lost. The Lean file is unchanged since the merge base.
- Downstream use: `affine_lattice_interpolation` applied to the central lattice of §4.8 has 4 clauses: affine lattice a+Σℤb_i → AdelicAlgebraicGroups §4.15 (ii); ℂ-independence → §4.15 (ii); finite exceptional set → §4.7; rapid vertical decay → §0.3.
- Ids: no layer, heading or Lean declaration is removed, renamed or renumbered; the six layers of the merge base keep their ids and titles.

Overlap check: read AutomorphicSpectralTheory (on `main` and at #3027), AutomorphicFormsOnReductiveGroups and GanGrossPrasadUnitaryGroups. Nothing is shared. The five closed contracts now cite the supplier sections that state those objects, and §§1.4–1.5 keep only the rational-difference transport and the multiplier compatibility. A search of the open heads and of `main` for the Kostant centralizer, `tempered_infChar`, `tensor_generic_semisimple`, `isotypic_seminorm_le` and the central parameter lattice finds no second owner.

Source independence: changed passages only. Eight changed passages (the proof routes of §§1.6, 3.1, 4.1, 4.7, the supplier clauses of §§1.4–1.5, the five new contract sentences, the References paragraph) were compared with 2 sources (bplzz Lemmas 2.22, 2.25, 3.14 and Proposition 2.24; bpcz §2.8.4). None is shared; the longest common run is two words ("compact abelian"). The largest share is bplzz, 47 of 91 parenthetical locators. Contents were not compared, because no layer was added, removed or reordered.

Research link: The multiplier and isolation theorems are those of Beuzart-Plessis–Liu–Zhang–Zhu (2019; Theorems 2.13, 3.6, 3.19), used there for the global Gan–Gross–Prasad conjecture, with the quotient analysis of Beuzart-Plessis–Chaudouard–Zydor (2022) and Lapid (2013). This rests on the README's Summary and the sources read (bplzz §§2–3, bpcz §§2.2, 2.8).

## Not verifiable

- [Wal92] §10.1 (Wallach, *Real reductive groups II*), the source of the Petersson comparison in the question above: not opened. Its use is located in bpcz at line 2021.
- Kostant's Theorems 4.8–4.9 [Kos75]: not opened. They are consumed through AutomorphicFormsOnReductiveGroups §2.12 and located at their use in BPLZZ Lemma 2.22 (bplzz lines 740–761).

## Source issues

- **Misprint** in bplzz at Lemma 2.22, proof, p.16: the source says the annihilating polynomial is the product of X − t_λz over the weights λ of τ; it should use t_{−λ}z, whose roots z(α+λ) are the characters of V⊗τ under its own t_λ convention; affects nothing.
- **Error** in bplzz at the proof of Proposition 2.24, p.18: the source says the tempered infinitesimal characters are exactly the union over θ_G of ih*_ϑ⊕Y*_ϑ; it should say they are contained in it (for SU(2) the lattice point 0 is no character); affects nothing, since only the inclusion is used.

## For the human reviewers

- none
