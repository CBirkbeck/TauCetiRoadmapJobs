# Review of AutomorphicSpectralTheoryPartII (pull request #4856 at 70e094a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 64 changed lines since `6efc72c`. Accepted. The folder is unchanged since the previous review; what changed is the supplier AutomorphicFormsOnReductiveGroups, and the five closed contracts were checked again against its §§2.10, 2.12–2.14 and AdelicAlgebraicGroups §4.15 at this head, together with the sentences added to the four contracts that stay open. There are two small corrections (the proof route of §3.1 credits §2.14 with a Hilbert-norm bound that §2.14 does not state, and the description gives no order against #4628) and two format notes about untouched text; none blocks. Nothing is left for the human reviewers.

## C01 — The proof route of §3.1 takes from AutomorphicFormsOnReductiveGroups §2.14 a seminorm bound that §2.14 does not state

An implementer who follows the route (README line 931) looks in §2.14 for the estimate that makes the sum over a Petersson-orthonormal K-basis converge, and does not find it. The convergence of `Σ_v p(I_P(λ,f)v)p′(v)` needs `p′(v)≤c(1+κ_τ)^r` for Petersson-unit `v` of K-type τ. BPCZ take this from [Wal92] §10.1 in the form `p(φ)≤c‖R(1+C_K)^rφ‖_Pet` (proof of Proposition 2.8.4.1, p.228; bpcz line 2021). §2.14's `isotypic_seminorm_le` bounds `p(e_σv)` by another Fréchet seminorm `q` of `v`; for `v` already of type σ it gives nothing, and it holds in spaces where the Hilbert comparison fails: on the sequences with `sup_k|a_k|e^{|k|}(1+k²)^n<∞` under rotation by `SO(2)`, `p(e_k)/‖e_k‖_{ℓ²}=e^{|k|}`. The other two inputs of that proof, the multiplicity bound and `Σ_τ(1+κ_τ)^{−N}<∞`, are §2.14's `isotypic_mult_le` and `dim_le_casimir`.

The bound itself is short from sections on `main`: AutomorphicSpectralTheory §1.1 identifies the topology with the smooth-vector Sobolev topology of the unitary realization, and for unit `v` of type τ and `X` in an orthonormal basis `‖R(X)v‖²≤⟨(2C_K−Ω)v,v⟩=2κ_τ−c_Ω`, since `−ΣX_i²−ΣY_j²=2C_K−Ω` and the Casimir Ω is scalar; induction on the degree gives the power. The smallest change: after "as in AutomorphicFormsOnReductiveGroups §2.14" add "and the domination of each continuous seminorm by `‖R(1+C_K)^r·‖_Pet`, from AutomorphicSpectralTheory §1.1 and the scalar action of the Casimir", and add AutomorphicSpectralTheory §1.1 to the *Needs* line of §3.1.

## C02 — The description states no order against #4628, which also edits this README and conflicts with this pull request in seven others

The description now says that this pull request is rebased on #4629, which settles that pair. For #4628 it gives an order only for CongruenceSpectralGap. #4628 rewrites "SpectralManifolds SM3" as "SpectralManifolds Layer 3" in the *Needs* lines of §2.5 and §2.18 (README lines 602 and 911), outside this pull request's hunks, so the two edits to this README are disjoint; the heads conflict in AdelicAlgebraicGroups, AutomorphicLFunctionsAndLocalFactors, CongruenceSpectralGap, EndoscopicTransferAndUnitaryTraceComparison, IgusaVarietiesAndTorsionConcentrationPartII, LocalLanglandsCorrespondenceForG2 and ScholzeFunctorAndModpCohomologyOfTheLubinTateTower. A sentence would settle it: "#4628 also edits these seven READMEs; whichever of the two merges second merges `main` in and resolves them. In AutomorphicSpectralTheoryPartII the edits are disjoint."

## N01 — Untouched text: README, the Summary (line 3) and the proof route of §2.1 (line 492), say the roadmap follows a source

"For the analysis on automorphic quotients it follows Beuzart-Plessis, Chaudouard and Zydor" and "Follow Lemma 2.4.3.1". Possible rewordings: "The analysis on automorphic quotients uses the weighted spaces of Beuzart-Plessis, Chaudouard and Zydor" and "Use the argument of Lemma 2.4.3.1".

## N02 — Untouched text: README, Scope and ownership (line 1563), gives ModularCurvesPartII §1.4a the bold title **Lattice sigma function**

On `main` that section is headed "Sigma, quasi-periods and the oriented Legendre relation". Use that title or drop the bold.

## Verified sound

**Previous remarks** (the review at 34bb553; the folder has not changed since). Its C01, the missing order against #4628 and #4629: partly repaired, the description now reads "This pull request is rebased on #4629 before either merges"; the #4628 half stands above as C02. Its N01 and N02 lie in untouched text and stand above unchanged. Its question on the K-type estimate of §3.1 was not answered; after reading the BPCZ proof and the supplier sections it is now C01.

**Adversarial table.**

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.4 annihilator, from AutomorphicFormsOnReductiveGroups §2.12 | 𝔤𝔩₁, weight λ; 𝔰𝔩₂, τ standard, V trivial (α=1) | (t₋λz)(α)=z(α+λ), t_λ would give α−λ; Casimir roots ((1±1)²−1)/4 = 3/4, −1/4; τ itself has 3/4 | sign agrees with Conventions and with §2.12's `P_z` | none |
| §1.5 generic semisimplicity, from §2.13 | SL₂(ℝ), ξ trivial, τ standard; τ trivial | χ_{λ+1}=χ_{λ−1} iff λ+1=±(λ−1) iff λ=0: Coll={0}; R(1)=2ℤ shifted by ∓1: Red=odd integers; τ trivial: Coll=∅ | README's "complement of both hyperplane families" is ℂ∖(odd∪{0}) | none |
| §1.6 tempered strips, from §2.10 with §0.4 | SL₂(ℝ); PGL₂(ℝ); SU(2) | compact torus: pr(ρ+X*)=1+ℤ=ℤ, split: Y={0}, ν∈iℝ; PGL₂: 1+2ℤ, D_k (k even) at k−1 odd; SU(2): 0∈ℤ is no character | containment only, as README Check says; §2.10's lattice equals `Yϑ` | none |
| §3.1 K-type inputs, from §2.14 | K=SO(2); weighted sequence space under SO(2); unitary rep with scalar Casimir | Σ(1+n²)^{−r}<∞ iff r>1/2; p(e_k)/‖e_k‖=e^{\|k\|} though `isotypic_seminorm_le` holds; ‖R(X)v‖²≤2κ_τ−c_Ω | dimension and summation inputs supplied; Hilbert comparison not in §2.14 | C01 |
| §§4.1, 4.5–4.8 central lattice, from AdelicAlgebraicGroups §4.15 | GL₂/ℚ, M diagonal; G=M=G_m/ℚ; GL₂ over imaginary quadratic E, M diagonal | c_M¹=0, k=0, one point; k=0, X_J(ω)={ω}; c_M¹=(iℝ)², ∞-types (n,−n), k=1≤2, generator nonzero | ℂ-independent generators, as `affine_lattice_interpolation` requires | none |
| Four kept contracts, sentences on AdelicAlgebraicGroups §3.9 | GL₂(ℝ), K′=nO(2)n⁻¹, n=[[1,1],[0,1]] | n⁻¹diag(a,b)n=[[a,a−b],[0,b]]∈O(2) iff a=b=±1: K′∩T(ℝ)={±I}, index 2 in {±1}² | K′ admissible by §3.1 yet fails §3.9's hypothesis: "not required" is true | none |
| `finite_rank_weierstrass_product` | Λ=∅; Λ={0} | product 1, never 0; product z, derivative 1 at 0 | true; file unchanged | none |
| `polynomial_zero_fiber_interpolation` | ψ=0; n=0 | ν=0; ν constant 0 or 1 | true | none |
| `affine_lattice_interpolation` | k=0, A=∅, n≥1; k=0, A={a}; n=0 | (z₁−a₁)exp(Σz_j²), \|exp(z²)\|=e^{x²−y²}; exp(Σz_j²)≠0; ν=0 or 1 | true | none |
| Sample §0.4 (cited by the §2.10 contract) | BPLZZ Lemma 2.19, p.13 | a*_T=h*_ϑ, it*_c=h*_{−ϑ}; ϑ_T is +1 on the split part (bplzz lines 621–637) | locator and statement agree | none |
| Sample §1.5 | BPLZZ Lemma 2.25, p.20 | minimal parabolic, σ finite-dimensional, ξ generic: I(σ_ξ)⊗τ semisimple via a₀-filtration (bplzz lines 971–984) | agree | none |
| §1.4, §1.6, §§4.6–4.8 locators | BPLZZ Lemma 2.22 p.16; Prop. 2.24 pp.17–18; Lemmas 3.12–3.14 pp.26–27 | δ(z)=ΣS_i(z)v_i; union over θ_G of ih*_ϑ⊕Y*_ϑ; lattice L_M in c*_{M,ℂ}/a*_{M,ℂ} (bplzz lines 744–775, 838–844, 1263–1309) | agree | none |
| §3.1 locator | BPCZ Proposition 2.8.4.1, Remark 2.8.4.2, pp.227–229 | statement and proof with (2.8.4.3)–(2.8.4.4) (bpcz lines 1980–2042) | agree | C01 |

- Source locators read against the text: 7 (bplzz 6, bpcz 1), at the lines given in the table. Of the seeded sample only §§0.4 and 1.5 fall in changed or affected text; the other thirteen targets are untouched and unaffected.
- Supplier sections read at this head: AutomorphicFormsOnReductiveGroups §§2.10–2.14 (since 34bb553 only §2.11 changed there: `r≥0`, no Whittaker hypothesis; §2.13 uses its `R(σ)` unchanged); AdelicAlgebraicGroups §3.1 (admissible subgroup), §§3.9, 4.15; AutomorphicSpectralTheory §§0.49, 1.1.
- Cross-roadmap citations resolved: the six new ones (AutomorphicFormsOnReductiveGroups §§2.10, 2.12, 2.13, 2.14; AdelicAlgebraicGroups §§3.9, 4.15) exist at this head; both suppliers list this roadmap among their consumers (lines 1544 and 5467).
- Dependency check: `depcheck: 47 roadmaps, 189 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Every file changed outside the folder lies in a folder the pull request names as its own.
- Automatic checks at this head: all passed.
- Elaboration of `TauCetiRoadmap/AutomorphicSpectralTheoryPartII/Suggested.lean`: three `declaration uses sorry` warnings (lines 95, 108, 118), nothing else. The file is unchanged since the merge base, has no `variable` block, and every theorem carries its binders in its own signature.
- Ids: no layer, heading or Lean declaration removed, renamed or renumbered; the README of #4628 and of #4629 differs from the merge base in lines 602 and 911 only.
- Downstream use: `affine_lattice_interpolation` on the central lattice of §4.8, 4 clauses: affine lattice → AdelicAlgebraicGroups §4.15 (ii); ℂ-independence → §4.15 (ii); finite exceptional set → §4.7; rapid vertical decay → §0.3.

Overlap check: read AutomorphicSpectralTheory, GanGrossPrasadUnitaryGroups, AutomorphicFormsOnReductiveGroups; nothing shared. The five closed contracts cite the sections that own those statements, and §§1.4–1.5 keep only the rational-difference transport and the multiplier compatibility.

Source independence: changed passages only. Six changed passages (supplier clauses of §§1.4–1.5, routes of §§1.6, 3.1, 4.7, the References paragraph) compared with 2 sources (bplzz Lemmas 2.22, 2.25, 3.14, Proposition 2.24; bpcz §2.8.4), none shared; largest share bplzz, 47 of 91 locators; contents not compared, since no layer was added, removed or reordered.

Research link: The multiplier and isolation theorems are those of Beuzart-Plessis–Liu–Zhang–Zhu (2019), used for the global Gan–Gross–Prasad conjecture, with the quotient analysis of Beuzart-Plessis–Chaudouard–Zydor (2022) and Lapid (2013). Rests on the README's Summary and on bplzz §§2–3 and bpcz §2.8 as read.

## Not verifiable

- [Wal92] §10.1 (Wallach, *Real Reductive Groups II*): not opened; its use is read in bpcz at line 2021, and C01 derives the bound independently.
- Kostant's Theorems 4.8–4.9 [Kos75]: not opened; consumed through AutomorphicFormsOnReductiveGroups §2.12 and located at their use in BPLZZ Lemma 2.22.

## Source issues

- **Misprint** in bplzz at Lemma 2.22, proof, p.16: the source says the annihilating polynomial is the product of X − t_λz over the weights λ of τ; it should be X − t_{−λ}z, with roots z(α+λ), under its own convention (t_wP)(α)=P(w⁻¹α); affects nothing.
- **Error** in bplzz at the proof of Proposition 2.24, p.18: the source says the tempered infinitesimal characters are exactly the union over θ_G of ih*_ϑ⊕Y*_ϑ; it should say they are contained in it (for SU(2) the lattice point 0 is no character); affects nothing.

## For the human reviewers

- none
