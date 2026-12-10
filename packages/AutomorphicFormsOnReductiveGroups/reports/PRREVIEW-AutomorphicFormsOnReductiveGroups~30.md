# Review of AutomorphicFormsOnReductiveGroups (pull request #4856 at e19a7c0)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 21 changed lines since `c55486b`, which add §7.8 (the adelization of vector-valued Siegel modular forms for `Sp₂g`) with its entries in the Layer 7 dependencies, the downstream consumers and the Tau Ceti supplier contract. The mathematics of §7.8 was recomputed (well-definedness, the `K∞`-type, the Hecke relation with its inverse double coset, the four Checks) and is correct; its three supplier citations and four Tau Ceti declarations exist and state what is used. There is no finding; two small corrections and two format notes, none blocking. The two points for the human reviewers stand.

## C01 — The locator of §7.8 supports the level-one multiplicity statement only, not the explicit lift, general level or the Hecke relation

A reader who opens the source at the cited place to see how `φ_F` is built, or why `φ_{F|[ΓαΓ]}=R(1_{K_fα_f⁻¹K_f})φ_F`, finds neither. Chenevier–Taïbi §5.2 (`chenevier-taibi-discrete-series` lines 1711–1719) recalls, as classical and without proof, the inclusions `S_k(Γ_g)⊂L²_k(Γ_g)⊂M_k(Γ_g)` and that the two dimensions count the discrete, respectively cuspidal, representations of `Sp₂g` with archimedean component `ρ_k`, for the full modular group only. The formula for `φ_F`, an arbitrary `K_f`, the `𝔭⁻` characterization, the Petersson comparison and the Hecke relation are the roadmap's own derivation (which I checked, see the table kept with the report).

The smallest change is to the closing parenthesis (line 1528): say that §5.2 is cited for the level-one identification of `L²_k` and `S_k` with multiplicities of `ρ_k`, and that the rest is derived here from the cited sections. A source for the explicit lift (Asgari–Schmidt, *Siegel modular forms and representations*, treats the scalar-valued level-one case) would be a welcome addition, not a requirement.

## C02 — The third Check of §7.8 reads as if `−1∈Γ` always held

"`−1∈Γ` gives `F=F|_k(−1)=(−1)^{k₁+⋯+k_g}F`, so `M_k(Γ)=0` when `k₁+⋯+k_g` is odd" (line 1536) stands in a section whose `K_f` is arbitrary. For the principal level 3, `−1∉Γ`, and already for `g=1` the space `M₁(Γ(3))` is nonzero (it contains Eisenstein series of weight one). The computation `ρ(−1_g)=(−1)^{k₁+⋯+k_g}` is right. Would open the Check with "When `−1∈Γ`, for instance at `K_f=Sp₂g(Ẑ)`, …".

## N01 — §2.18 does not say what "real" means for `Λ` when the centre is not compact

In `regular_integral_unitary_discreteSeries` (line 596) `Λ` is "real, integral", for every group of the supplied class. For `GL₂(ℝ)` the reading matters: `D_k(0)⊗|det|^{it}` has a parameter that is real on the roots and does not lie in the real form `i𝔱₀^*⊕𝔞₀^*` of §2.10. Would add "real, that is, in the real form of §2.10".

## N02 — Two supplier contracts that the README already has on `main` remain declared

The Banach density of compact-finite vectors (on CompactGroups) and the reductive enveloping centres (on LieHighestWeight) are still written as contracts the supplier is to meet. They are unchanged by this pull request and do not block; the repair offered is the same as for a new one: state each in its supplier as a new section at the end of the layer whose subject it is, and cite it, or state it here if it is special to this roadmap.

## Previous findings

The previous report had no finding (R) and no small correction; its format note is accounted for here.

- N01 — not repaired: "a representative `Λ` that is real, integral" (line 596); written again above as N01.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §7.8 `φ_F` well defined | `γg_∞u=γ'g'_∞u'`, `δ=γ'⁻¹γ` | `g'_∞=δg_∞`, `u'=δu`, so `δ∈Sp₂g(ℚ)∩K_f=Γ`; cocycle gives `F|_k(δg_∞)=(F|_kδ)|_kg_∞=F|_kg_∞` | true; `|_k` is a right action |
| §7.8 `K∞`-covariance and type `F_k` | `κ=(A B;−B A)`; `g=1`, `κ_θ` | `J(κ,i1_g)=A−iB`; coordinates transform by `ρ^∨(A−iB)≅ρ(A+iB)` on `U(g)`; `g=1`: `J=e^{−iθ}`, character `e^{ikθ}` | type `F_k` under `κ↦A+iB`; the inverse identification would give `F_k^∨`, excluded by Check 1 |
| §7.8 `𝔭⁻` and holomorphy | `g=1` against §§6.1, 7.2 | weight on `𝔭⁻` is `−2`; §7.2's `L` lowers the right weight `e^{ikθ}` by 2 and `R(L)φ_f=0` | conventions agree |
| §7.8 `L²_k(Γ)≅Hom(ρ_k,𝒜²)` | `g=1`: `k=0`, `k=4`, `k=12` at level one | `k=0`: constants, `L₀` trivial, both sides 1; `k=4`: `L²₄=0`, no `D₄⁺` in `𝒜²` at level one; `k=12`: `ℂΔ`, 1 | agree; uses `f=f*α` (ALS.F.6(ii)) for `𝔤`-stability of `𝒜²`, and unitarity for irreducibility of the image |
| §7.8 Hecke relation | `K_fβK_f=⊔γ_jK_f`, `γ_j∈Sp₂g(ℚ)` | `R(1_{K_fβK_f})φ_F=φ_{ΣF|γ_j⁻¹}`; with `β=α_f⁻¹`, `K_fα_fK_f=⊔K_fγ_j⁻¹` and `Γ\ΓαΓ→K_f\K_fα_fK_f` bijective | `γ_j⁻¹=α_i`: the inverse double coset is the right one; `β=α_f` would give `ΣF|α_i⁻¹` |
| §7.8 level one, `α` and `α⁻¹` | `diag(p^a,p^{−a})` | inverse is the conjugate by `J∈Sp₂g(ℤ)` | same double coset |
| §7.8 Check 2 | `Δ`, `diag(y^{1/2},y^{−1/2})` | `J=y^{−1/2}`, `ρ(J)⁻¹=y⁶`, value `y⁶Δ(iy)`; §7.2 at `diag(y,1)`: `y⁶·1·Δ(iy)` | equal |
| §7.8 Check 3 | `−1_{2g}`; `Γ(3)`, `g=1` | `ρ(−1_g)=(−1)^{Σk_i}`; `−1∉Γ(3)` and `M₁(Γ(3))≠0` | true under its premise; C02 |
| §7.8 Check 4 | `E₄` | `|E₄|²y⁴·y⁻²=y²` at the cusp, integral diverges; `M₄=ℂE₄`, `S₄=0` | true |
| §7.8 against §6.9 for `k_g<0` | `k` dominant in `ℤ^g` | §6.9 defines `L_k` for `k_g≥0` only; the "Hence" sentence is conditional on `L_k` of §6.9 | no clash |
| Description: "64 new units in 15 supplier roadmaps"; this roadmap's row | the table of new units | `3+3+14+11+1+5+1+8+7+2+4+1+1+1+2=64`, 15 rows; this folder adds 14 headings, §7.8 among them | agree |

Rows for untouched statements stand as in the previous review, of `c55486b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.8 | ArithmeticLocallySymmetricSpaces ALS.F.6 | yes | yes | automorphic forms, constant terms, cusp forms, `f=f*α`; square-integrability is stated there for cuspidal functions, and `𝒜²` is defined in §7.8 itself |
| §7.8 | AdelicAlgebraicGroups §4.2 | yes | yes | strong approximation for connected, absolutely almost simple, simply connected `G` with `G_S` noncompact; `Sp₂g`, `S={∞}` is an instance |
| §7.8 | ClassicalGroups §3.3 (RepresentationTheory, on `main`) | yes | yes | irreducible rational `GLₙ`-representations by dominant weight, all integer coordinates kept |
| LevelOneAutomorphicFormsForClassicalGroups (the needs lines at its lines 1904 and 2231, and line 2220) | AutomorphicFormsOnReductiveGroups §7.8 | yes | yes | `dim L²_k(Γ_g)`, `dim S_k(Γ_g)` as multiplicities of `ρ_k`, and the Hecke compatibility |

- Source locators checked against the text: 1 (Chenevier–Taïbi §5.2, HAL version, extraction lines 1701–1733; footnote 15 at 1706–1708 as §6.9 uses it). The README flags no locator as unverified.
- Seeded sample: §7.8 lies in the change and was reviewed in full; §§7.2 and 7.2a are cited by it and their witnesses (`j(r_θ,i)=e^{−iθ}`, `y⁶Δ(iy)`) were recomputed against it; the other twelve targets lie in no changed passage.
- Library declarations opened at the pin: `TauCeti.SiegelUpperHalfSpace`, `TauCeti.siegelAction`, `TauCeti.siegelFactor`, `TauCeti.siegelFactor_mul`, all in `TauCeti/Analysis/Complex/SiegelUpperHalfSpace.lean`; the factor is `CΩ+D` and the action `(AΩ+B)(CΩ+D)⁻¹`, as §7.8 writes them.
- Supplier-addition form: §7.8 follows §7.7 at the end of Layer 7, before its Examples, with the next free id; it has a needs line and no record line; the other added lines stand in the Layer 7 dependencies, the downstream consumers and the Tau Ceti contract, and each names only what §7.8 uses or who uses it. No old line changed otherwise.
- Duplication: no roadmap on `main` states a Siegel adelization (searched by object); on `main` LevelOneAutomorphicFormsForClassicalGroups declares it as a contract on this roadmap, which §7.8 now closes.
- Automatic checks: all passed. Dependency check: `depcheck: 31 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/Suggested.lean` gives the one `sorry` warning (line 47); the file is unchanged and the elaborated type of `compactFinite_dense_locallyConvex` keeps all its binders.
- Record check: 8 layers at the merge base and at the head, none removed or retitled; 0 headings and 0 Lean declarations removed. Changes outside the folder lie within the folders the pull request owns.

Overlap check: read AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors, SmoothBanachRepresentations and AutomorphicSpectralTheoryPartII (on `main`, the first two also at this head), and LevelOneAutomorphicFormsForClassicalGroups at this head; the Siegel adelization is owned here alone and cited by LevelOneAutomorphicFormsForClassicalGroups; #3027's §6.8a and this head's §6.9 stand as in the previous review, with the order given in the description; nothing else shared.

Source independence: changed passages only; 1 passage compared with 1 source (§7.8 with Chenevier–Taïbi §5.2), none shared, longest common run under 5 words; largest share Bernstein–Krötz by citation count, as before; one unit added inside Layer 7 and no layer added, removed or reordered, so contents not compared.

Research link: §§2.12–2.13 are the centralizer and tensor-semisimplicity lemmas of Beuzart-Plessis–Liu–Zhang–Zhu (2021) toward Gan–Gross–Prasad; §§2.18 and 2.21 are the real-place inputs of Gan–Savin (2023), resting on Salamanca-Riba (1999) and Kostant (1978); §2.26 is BLGGT (2014), Lemma 2.2.3; §2.11 is Jiang–Sun–Zhu, Proposition 3.1; §§6.9 and 7.8 are the dictionary Chenevier–Taïbi (2019) use in their §5.2. Rests on the sources read.

## Not verifiable

- Kostant, *On Whittaker vectors and representation theory*, Theorems 3.9 and 6.7.2, and Vogan, *Gelfand–Kirillov dimension for Harish-Chandra modules*, Theorem 6.2: settled as cited by locator only (previous reviews).
- Salamanca-Riba, Duke Math. J. 96 (1999): not read; checked as stated in Huang, Theorem 9.8 (previous reviews).
- Gan–Savin: read only as arXiv v2 (previous reviews).
- Asgari–Schmidt, named in C01 as a possible further source: not opened; offered only.

## Source issues

- none

## For the human reviewers

- Roadmap-level loop: this roadmap cites SmoothRepresentationsOfLocalGroupsPartII §§0.6 and 1.7, whose sections reach back to this roadmap's §2.1 through NoncompactQuantumSymmetry; acyclic by section, and stated in the description.
- Licence and reading: §2.18 cites Salamanca-Riba (1999), and §2.21 cites Kostant (1978) and Vogan (1978), through statements in other papers; none of the three primary texts was read. Gan–Savin was read only as arXiv v2.
