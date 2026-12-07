# Review of AbelianSchemesWithThetaStructuresAndTheirCohomology (pull request #3533 at 0773b4c)
Folder: `TauCetiRoadmap/ShortGRH/AbelianSchemesWithThetaStructuresAndTheirCohomology/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 553 changed lines since `c5393aa`. Every passage the diff adds or changes was read and its statements recomputed, above all the part new since the last reviewed head: the Hecke algebra `𝓗(𝔑)` defined as the double-coset ring of the pair `(K(𝔑), GU⁺)` (8.1, 8.2, 9.2, 9.3, 9.5, 9.6, 10.5), together with 9.1, 10.4 (c), 10.10 (c) and the citations moved to CrystallineRepresentationsAndKisinModules §§3.1–3.7. No statement was found false, unsupported or unowned, and every supplier section and library declaration the change cites exists where it is cited. Accepted, with no findings, no small corrections and no format notes; one fact about 10.5 is left for the human reviewers.

## Previous findings

- The previous review (at `2580282`) had no findings, small corrections or format notes; there is nothing to repair.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 8.1: `K(𝔑)` is compact open in `GU` and lies in `GU⁺` | `g ∈ GU ∩ GL_n(Ô)`, `c·gᴴg = ε` | `gᴴg = ε/c ∈ GL_n(Ô)` forces `c ∈ ℚ_{>0} ∩ Ẑ^× = {1}`; closed condition in compact `GL_n(Ô)`; `g⁻¹` integral | holds; `(K(𝔑), GU⁺)` is a Hecke pair |
| 8.1 (a): `g_{w,j} ∈ GU⁺` | components at `w`, `w̄`, other places over `ū`; `j = 0`, `j ≥ 1` | `c_w = 1` at `w`; `c̄_w c_w` has valuation `f` at `p` only, so `p^{jf}·gᴴg ∈ Ẑ^×`; inverse at `w`: `diag(ϖ1_j, 1)`; at `w̄`: valuation `j·v(c_w) − 1 ≥ 0` | holds; `j = 0` gives `g = 1`, `τ = 1_K` |
| 8.1 (a): cosets `g_AK(𝔑)` distinct, union the double coset | `k = j_w(h)k′`, `k′_w = 1` | `(k′ᴴk′)_w = (k̄′_{w̄})ᵀ` scalar, so `k′` commutes with `g_{w,j}`; `d·hᵀ = uγ_A` gives `j_w(hd) = j_w(γ_Aᵀ)j_w(uᵀ)`; `g_B⁻¹g_A` at `w` is `γ_Bγ_A⁻¹` | holds, with WeilRepresentationsOnBanachSpacesOfData §9.1 (a) as cited |
| 8.2: `P_i(m ∗ τ_L) = P_i(m)·t_L` | `m = 1_K`, one letter; `m = 1_{gK}`; two letters | `P(τ_{w,j}) = Σ_A F(p_{g_A}) = F(π)∘t(w,j)`; `Σ_b F(p_{gb}) = F(F_g)∘F(π)∘t = F(p_g)∘t`; two letters give `c ⊗ (u∘t₁∘t₂)` | consistent with the defining identity of `t(w, j)` and with the composition order |
| 8.2: agreement with the formal proof's form | §1.4 (b) of AdelicUnitaryGroupsAndAlgebraicModularForms | `(aa′) ⋆ 1_K = (a ⋆ 1_K) ∗ (a′ ⋆ 1_K)` for `a′` in the idealiser; `[ShortProof]` field quantifies over `b` supported on `GU⁺` and additive `Ψ` | same statement |
| 9.2 (b), closing parenthesis | `𝔑 ∈ w₁`, `𝔑 ∉ w̄₁`, coset `ksK`, `s_{w₁} = 1` | `k″ = j_{w₁}(k_{w₁}ᵀ)`: at `w₁` it is `k_{w₁}⁻¹ ≡ 1 mod 𝔑`, at `w̄₁` no condition; `(ksk″)_{w₁} = 1` | holds, and uses exactly `𝔑 ∉ w̄₁` |
| 9.2 (c): the sign of `χ` | `x = j_{w₀}(h)`; regular representation | `π(x)π(f)v = Σ f(x⁻¹g)π(g)v`; `f(j(h⁻¹)g) = χ(h⁻¹)⁻¹f(g) = χ(h)f(g)`; `π(f)1_K = f` | both directions hold with `χ(h)^{−1}` as written |
| 9.3 (b): trace formula with `ã` | `G` finite, `K = 1`, `Γ = 1`, `σ` any; `Γ = G`, `W = A` | `Γ = 1`: both sides `Σ_x ã(x⁻¹σ(x))` (`= |G|·ã(1)` for `σ = 1`); `Γ = G`: `M` constants, both sides `Σ_g ã(g)` | holds; `a ∈ A[G]` case agrees since `ψ∘σ⁻¹` is right `K`-invariant |
| 9.3 (a), (d), 9.5, 9.6 with `f` in place of the coset function | `f` invariant on both sides | conjugation invariance from two-sided invariance; `(f·φ)(x) = Σ f(g)φ(xg)` matches (b) with `σ = 1`, `s = 1` | same statements as on `main` |
| 10.4 (c): `(B, χ)` from `(H, α)` | `ℤ + iℤ`, `H(z, w) = z w̄` | `E(1, i) = −1`, `E_B(1, i) = +1`; `B(u, iu) − B(iu, u) = 2πi·H(u, u)`; `exp(πi E_B(μ, λ)) = (−1)^{E(λ, μ)}` | Appell–Humbert data of 1.1 with positive Riemann form; matches the Lean hypothesis |
| 10.10 (c): base change for `ℤ/ℓ^m`, inertia trivial | `Y = 𝔾_m` for the smooth step; `m ≥ 1` | `H¹(𝔾_{m,A}, ℤ/ℓ) = A^×tᶻ/ℓ = ℤ/ℓ = H¹(𝔾_{m,Ω}, ℤ/ℓ)` (`A^×` is `ℓ`-divisible); five lemma for `m`; `g` is the identity on `Y_k` | follows from CohomologyOfFunctorsOnTestRings §8.5 (d) (i), §8.6 (c) as cited |
| 9.1, hypothesis "valuation ring of `Ω`" | `A = ℤ_(p) ⊂ ℚ`, `Y = Spec ℤ[1/2, i]` | conjugation fixes `𝔽_p` and swaps the two points of `Y_Ω`; with fraction field `Ω`, `ī ≠ −ī` in `k` | hypothesis needed and present |
| 10.11: weights after the renumbering to §3.4 (h) | cyclotomic character | §3.4 (h): weight `+1`, jump `−1`; here weight `−1`, so `h` here is `−h` there | conventions agree |
| 10.5 against the README at the merge base | former (a), (b) | (a) `h` onto the double-coset ring: 8.1 and §1.4 (b), `𝔄/𝔍_K ≅ ℋ`; (b) `π(a)v = π(a ⋆ 1_K)v`, kernel: §1.4 (a), (b) | content kept; see the last section |

- Record comparison with the README at the merge base: 10 layers, none removed, renumbered or retitled; one heading retitled under its number (10.4); 10.5 keeps its id and subject and becomes an index.
- Supplier citations resolved at this head: AdelicUnitaryGroupsAndAlgebraicModularForms §1.4 (a), (b); WeilRepresentationsOnBanachSpacesOfData §9.1 (a); CohomologyOfFunctorsOnTestRings §8.3 (b), §8.5 (d), §8.6 (c); CrystallineRepresentationsAndKisinModules §3.1 (a), (b), §3.4 (g)–(j), §3.5 (c)–(h), §3.7 (b), (c), (g), (h); EtaleCohomologyFoundations §§F.1, F.2.1, F.2.2, F.4.5, F.4.6; ComplexComparisonPartII §§C-1.1, C0.3, C0.4; AbelianSchemesAndArithmeticModuli §§A5.1, A5.3; AutomorphicFormsOnReductiveGroups §0.6. Each exists and states what it is cited for.
- Library declarations opened at the pins: `IsHeckeTriple`, `HeckeRing` (Mathlib, `NumberTheory/HeckeRing/Defs`); `HeckeCosetModule.mul`, `HeckeCosetModule.instRingHeckeRing`, `LeftCosetModule`, `LeftCosetModule.instModuleMulOpposite`, `HeckeCoset.heckeSum`, `DoubleCoset.multiplicity_def` (Tau Ceti, `NumberTheory/HeckeRing/`). `heckeSum` sums over right cosets `Γ₁a`, as the README says; no declaration for the action on invariants by sums over `bK` was found, as the README says.
- Source locators read: Stacks Tags 0GKD (Lemma 59.94.4, cospecialisation for smooth proper morphisms) and 03SN (Theorem 64.3.3, Frobenius acts trivially); `[ShortProof]` `Lib/Shimura/HeckeTower/HeckeData` and `Lib/Shimura/HeckeTower/Model` at the cited commit (`heckeAlgebra` a subalgebra of the group ring, `heckeSum` a sum of basis elements, `Model.IsHeckeAction` as 8.2 describes it).
- Elaboration: `lake env lean` on `Suggested.lean` gives the `sorry` warning only; one declaration, signature unchanged, docstring changed in two lines; `import Mathlib` only, no `set_option`.
- Dependency check: `depcheck: 50 roadmaps, 254 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks passed on this head.
- Changes outside `TauCetiRoadmap/ShortGRH/`: none.
- Downstream use: GaloisRepresentationsOfUnitaryEigenforms cites §8.1 (safe places), §9.2 (cuspidal types) and §9.3 (b) (weighted trace formula), 3 clauses: safe places → 8.1, unchanged; cuspidal type → 9.2, unchanged; trace of an operator of a group-ring element → 9.3 (b), last sentence.

Overlap check: read GaloisRepresentationsOfUnitaryEigenforms, PadicComparisonForFunctorCohomology, the ShortGRH index and AdelicUnitaryGroupsAndAlgebraicModularForms §1.4; the Hecke algebra of a Hecke pair, its coset module and its description in the group algebra are owned by AdelicUnitaryGroupsAndAlgebraicModularForms §1.4 and cited here; nothing else shared. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 4 passages compared with 2 sources (the Stacks project, `[ShortProof]`), none shared; largest share `[ShortProof]`, 50 pointer lines, which are Lean declaration names and not prose; arrangement not compared, as no layer is added, removed or reordered. Shimura (1971), ch. 3, was not read.

Research link: Layers 8–10 construct Galois representations in the cohomology of Kuga–Sato-type families over unitary moduli through an Eichler–Shimura congruence relation (Deligne 1969; Shimura 1971 for Hecke rings), and Layer 1 is the classical theory of theta functions (Frobenius 1884; Mumford 1966); this rests on the README's Origins and References.

## Not verifiable

- Shimura, *Introduction to the Arithmetic Theory of Automorphic Functions* (1971), ch. 3 and 7–8, cited in the Origins of 8.1 and 8.2: no legal copy held; cited by chapter only.
- Mumford 1966 and *Abelian Varieties*: no text held; they are cited in passages the change does not touch.
- The pull request's description was available only up to a cut inside the paragraph on SecondMomentsOfPoincareSeries; its later sections, among them the one on "the six further changes of the reviewers' list", which covers the Hecke algebra, were not read. Every sentence about this folder in the part read agrees with the head.
- Seeded sample: 8.2, 9.5 and 9.7 lie in changed text and were checked as above; the other sampled sections (1.1, 1.5, 3.2, 3.5, 3.6, 4.1, 4.4, 6.4, 6.5, 7.2, 7.6, 9.8) are untouched and were not reopened.
- Ownership against open pull requests was checked from the list of closest roadmaps and the sibling folders of this pull request only.

## Source issues

- none

## For the human reviewers

- Record: on `main`, 10.5 has two lettered statements (the group-ring algebra maps onto the double-coset ring; its action and kernel). At this head 10.5 is an index; the content is in 8.1 and AdelicUnitaryGroupsAndAlgebraicModularForms §1.4 (a), (b).
- Not tested: Shimura (1971), the source of the Hecke ring of a pair in 8.1 and 8.2, could not be read; wording was not compared with it.
